import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../domain/models/workout_record.dart';

class WorkoutSetCard extends HookConsumerWidget {
  final int index;
  final WorkoutSet set;
  final Function(WorkoutSet) onUpdate;
  final VoidCallback onRemove;
  final bool showRemoveButton;

  const WorkoutSetCard({
    super.key,
    required this.index,
    required this.set,
    required this.onUpdate,
    required this.onRemove,
    this.showRemoveButton = true,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 무게 컨트롤러
    final weightController = useTextEditingController(
      text: set.weight > 0 ? set.weight.toString() : '',
    );
    
    // 횟수 컨트롤러
    final repsController = useTextEditingController(
      text: set.reps > 0 ? set.reps.toString() : '',
    );
    
    // 1RM 수동 입력 여부
    final isManualOneRm = useState(set.manualOneRm != null);
    
    // 1RM 수동 입력 컨트롤러
    final oneRmController = useTextEditingController(
      text: set.manualOneRm?.toString() ?? '',
    );
    
    // 계산된 1RM
    final calculatedOneRm = useState<double?>(set.calculatedOneRm);

    // 무게 또는 횟수 변경 시 1RM 계산
    useEffect(() {
      void calculateOneRm() {
        final weight = double.tryParse(weightController.text) ?? 0;
        final reps = int.tryParse(repsController.text) ?? 0;
        
        if (weight > 0 && reps > 0) {
          // Brzycki 공식 사용: weight * (36 / (37 - reps))
          calculatedOneRm.value = weight * (36 / (37 - reps));
          
          // 상태 업데이트
          onUpdate(WorkoutSet(
            weight: weight,
            reps: reps,
            calculatedOneRm: calculatedOneRm.value,
            manualOneRm: isManualOneRm.value ? double.tryParse(oneRmController.text) : null,
          ));
        } else {
          calculatedOneRm.value = null;
        }
      }
      
      weightController.addListener(calculateOneRm);
      repsController.addListener(calculateOneRm);
      
      return () {
        weightController.removeListener(calculateOneRm);
        repsController.removeListener(calculateOneRm);
      };
    }, [weightController, repsController]);

    // 수동 1RM 변경 시 상태 업데이트
    useEffect(() {
      void updateManualOneRm() {
        final weight = double.tryParse(weightController.text) ?? 0;
        final reps = int.tryParse(repsController.text) ?? 0;
        final manualOneRm = double.tryParse(oneRmController.text);
        
        onUpdate(WorkoutSet(
          weight: weight,
          reps: reps,
          calculatedOneRm: calculatedOneRm.value,
          manualOneRm: isManualOneRm.value ? manualOneRm : null,
        ));
      }
      
      oneRmController.addListener(updateManualOneRm);
      
      return () {
        oneRmController.removeListener(updateManualOneRm);
      };
    }, [oneRmController, isManualOneRm.value]);

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 세트 번호 및 삭제 버튼
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '세트 ${index + 1}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (showRemoveButton)
                  IconButton(
                    onPressed: onRemove,
                    icon: const Icon(Icons.delete, color: Colors.red),
                    tooltip: '세트 삭제',
                  ),
              ],
            ),
            const SizedBox(height: 16),
            
            // 무게 및 횟수 입력
            Row(
              children: [
                // 무게 입력
                Expanded(
                  child: TextFormField(
                    controller: weightController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
                    ],
                    decoration: const InputDecoration(
                      labelText: '무게 (kg)',
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return '무게를 입력하세요';
                      }
                      final weight = double.tryParse(value);
                      if (weight == null || weight <= 0) {
                        return '유효한 무게를 입력하세요';
                      }
                      return null;
                    },
                  ),
                ),
                const SizedBox(width: 16),
                
                // 횟수 입력
                Expanded(
                  child: TextFormField(
                    controller: repsController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                    ],
                    decoration: const InputDecoration(
                      labelText: '횟수 (회)',
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return '횟수를 입력하세요';
                      }
                      final reps = int.tryParse(value);
                      if (reps == null || reps <= 0) {
                        return '유효한 횟수를 입력하세요';
                      }
                      return null;
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            // 계산된 1RM 표시
            if (calculatedOneRm.value != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    const Text(
                      '계산된 1RM:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${calculatedOneRm.value!.toStringAsFixed(1)} kg',
                      style: const TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            
            // 수동 1RM 입력 옵션
            Row(
              children: [
                Checkbox(
                  value: isManualOneRm.value,
                  onChanged: (value) {
                    isManualOneRm.value = value ?? false;
                    
                    // 상태 업데이트
                    final weight = double.tryParse(weightController.text) ?? 0;
                    final reps = int.tryParse(repsController.text) ?? 0;
                    
                    onUpdate(WorkoutSet(
                      weight: weight,
                      reps: reps,
                      calculatedOneRm: calculatedOneRm.value,
                      manualOneRm: isManualOneRm.value ? double.tryParse(oneRmController.text) : null,
                    ));
                  },
                ),
                const Text('1RM 수동 입력'),
              ],
            ),
            
            // 수동 1RM 입력 필드
            if (isManualOneRm.value)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: TextFormField(
                  controller: oneRmController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
                  ],
                  decoration: const InputDecoration(
                    labelText: '1RM 수동 입력 (kg)',
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  ),
                  validator: isManualOneRm.value
                      ? (value) {
                          if (value == null || value.isEmpty) {
                            return '1RM을 입력하세요';
                          }
                          final oneRm = double.tryParse(value);
                          if (oneRm == null || oneRm <= 0) {
                            return '유효한 1RM을 입력하세요';
                          }
                          return null;
                        }
                      : null,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

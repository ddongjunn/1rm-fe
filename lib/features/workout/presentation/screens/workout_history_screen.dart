import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:collection/collection.dart';

import '../../domain/models/workout_record.dart';
import '../providers/workout_history_provider.dart';
import '../providers/workout_provider.dart';
import '../widgets/exercise_dropdown.dart';

class WorkoutHistoryScreen extends HookConsumerWidget {
  const WorkoutHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final workoutHistoryAsync = ref.watch(workoutHistoryProvider);
    final exercises = ref.watch(workoutProvider.select((state) => state.exerciseNames));
    
    // 필터 상태
    final selectedExercise = useState<String?>('전체');
    final selectedDateRange = useState<DateTimeRange?>(
      DateTimeRange(
        start: DateTime.now().subtract(const Duration(days: 30)),
        end: DateTime.now(),
      ),
    );
    
    // 운동 목록에 '전체' 옵션 추가
    final exerciseOptions = ['전체', ...exercises];
    
    // 필터링된 운동 기록
    final filteredWorkouts = workoutHistoryAsync.when(
      data: (records) {
        if (records.isEmpty) return [];
        
        // 날짜 필터 적용
        var filtered = records.where((record) {
          if (selectedDateRange.value == null) return true;
          return record.date.isAfter(selectedDateRange.value!.start.subtract(const Duration(days: 1))) &&
                 record.date.isBefore(selectedDateRange.value!.end.add(const Duration(days: 1)));
        }).toList();
        
        // 운동 종류 필터 적용
        if (selectedExercise.value != null && selectedExercise.value != '전체') {
          filtered = filtered.where((record) => record.exerciseName == selectedExercise.value).toList();
        }
        
        // 날짜별로 그룹화 (DateTime 객체 사용)
        final grouped = groupBy<WorkoutRecord, DateTime>(
          filtered,
          (record) => DateTime(
            record.date.year,
            record.date.month,
            record.date.day,
          ),
        );

        return grouped.entries.map((entry) {
          final date = entry.key; // 이미 DateTime 객체
          return _WorkoutDateGroup(
            date: date,
            records: entry.value,
          );
        }).toList();
      },
      loading: () => [],
      error: (_, __) => [],
    );
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('운동 기록 히스토리'),
        actions: [
          // 필터 버튼
          IconButton(
            icon: const Icon(Icons.filter_alt),
            onPressed: () => _showFilterDialog(
              context,
              selectedExercise.value,
              selectedDateRange.value,
              exerciseOptions,
              (exercise, dateRange) {
                selectedExercise.value = exercise;
                selectedDateRange.value = dateRange;
              },
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // 필터 표시
          if (selectedExercise.value != null || selectedDateRange.value != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  if (selectedExercise.value != null && selectedExercise.value != '전체')
                    _buildFilterChip(
                      '${selectedExercise.value}',
                      Icons.fitness_center,
                      () {
                        selectedExercise.value = '전체';
                      },
                    ),
                  if (selectedDateRange.value != null)
                    _buildFilterChip(
                      '${DateFormat('yyyy/MM/dd').format(selectedDateRange.value!.start)} ~ ${DateFormat('yyyy/MM/dd').format(selectedDateRange.value!.end)}',
                      Icons.calendar_today,
                      () {
                        selectedDateRange.value = null;
                      },
                    ),
                ],
              ),
            ),
          
          // 운동 기록 목록
          Expanded(
            child: workoutHistoryAsync.when(
              data: (_) {
                if (filteredWorkouts.isEmpty) {
                  return const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.history_toggle_off,
                          size: 64,
                          color: Colors.grey,
                        ),
                        SizedBox(height: 16),
                        Text(
                          '조건에 맞는 운동 기록이 없습니다',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          '필터를 조정하거나 새로운 기록을 추가해보세요!',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  );
                }
                
                return ListView.builder(
                  itemCount: filteredWorkouts.length,
                  itemBuilder: (context, index) {
                    final group = filteredWorkouts[index];
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          child: Text(
                            DateFormat('yyyy년 MM월 dd일 (E)', 'ko_KR')
                                .format(group.date),
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ),
                        ...group.records.map((record) => Card(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 4,
                              ),
                              child: ListTile(
                                title: Text(record.exerciseName),
                                subtitle: Text(
                                  '${record.sets.length}세트 • ${DateFormat('HH:mm').format(record.date)}',
                                ),
                                trailing: const Icon(Icons.chevron_right),
                                onTap: () {
                                  // TODO: 운동 기록 상세 보기로 이동
                                  context.push('/workout-detail/${record.id}');
                                },
                              ),
                            )),
                      ],
                    );
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stack) => Center(
                child: Text('오류가 발생했습니다: $error'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// 날짜별 운동 기록 그룹
class _WorkoutDateGroup {
  final DateTime date;
  final List<WorkoutRecord> records;

  _WorkoutDateGroup({
    required this.date,
    required this.records,
  });
}

// 필터 다이얼로그 표시
Future<void> _showFilterDialog(
  BuildContext context,
  String? selectedExercise,
  DateTimeRange? selectedDateRange,
  List<String> exerciseOptions,
  void Function(String?, DateTimeRange?) onFilterApplied,
) async {
  String? tempExercise = selectedExercise;
  DateTimeRange? tempDateRange = selectedDateRange;

  final result = await showDialog<Map<String, dynamic>>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('필터 옵션'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('운동 종류', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            // 기존 ExerciseDropdown 위젯 사용
            ExerciseDropdown(
              exercises: exerciseOptions,
              selectedExercise: tempExercise ?? '',
              onChanged: (value) => tempExercise = value,
            ),
            const SizedBox(height: 16),
            const Text('날짜 범위', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: () async {
                // From-To 캘린더로 한 번에 시작일과 종료일 선택
                final now = DateTime.now();
                final initialDateRange = tempDateRange ?? 
                  DateTimeRange(
                    start: now.subtract(const Duration(days: 30)),
                    end: now,
                  );
                
                final pickedDateRange = await showDateRangePicker(
                  context: context,
                  initialDateRange: initialDateRange,
                  firstDate: DateTime(now.year - 1),
                  lastDate: now,
                  saveText: '선택',
                  cancelText: '취소',
                  confirmText: '확인',
                  helpText: '날짜 범위 선택',
                  errorFormatText: '유효하지 않은 형식입니다',
                  errorInvalidText: '유효하지 않은 범위입니다',
                  errorInvalidRangeText: '유효하지 않은 범위입니다',
                  fieldStartHintText: '시작일',
                  fieldEndHintText: '종료일',
                  builder: (context, child) {
                    return Theme(
                      data: Theme.of(context).copyWith(
                        colorScheme: Theme.of(context).colorScheme.copyWith(
                          primary: Theme.of(context).colorScheme.primary,
                          onPrimary: Theme.of(context).colorScheme.onPrimary,
                        ),
                      ),
                      child: child!,
                    );
                  },
                );
                
                if (pickedDateRange != null) {
                  tempDateRange = pickedDateRange;
                }
              },
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    tempDateRange != null
                        ? '${DateFormat('yyyy/MM/dd').format(tempDateRange!.start)} ~ ${DateFormat('yyyy/MM/dd').format(tempDateRange!.end)}'
                        : '날짜 선택',
                  ),
                  const Icon(Icons.calendar_today, size: 18),
                ],
              ),
            ),
            if (tempDateRange != null) ...[
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: () => tempDateRange = null,
                child: const Text('날짜 초기화'),
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('취소'),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(context, {
              'exercise': tempExercise,
              'dateRange': tempDateRange,
            });
          },
          child: const Text('적용'),
          style: TextButton.styleFrom(
            foregroundColor: Theme.of(context).colorScheme.primary,
          ),
        ),
      ],
    ),
  );

  if (result != null) {
    onFilterApplied(
      result['exercise'] as String?,
      result['dateRange'] as DateTimeRange?,
    );
  }
}

// 필터 칩 위젯
Widget _buildFilterChip(String label, IconData icon, VoidCallback onDeleted) {
  return Padding(
    padding: const EdgeInsets.only(right: 8.0),
    child: Chip(
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16),
          const SizedBox(width: 4),
          Text(label),
        ],
      ),
      onDeleted: onDeleted,
      deleteIcon: const Icon(Icons.close, size: 16),
    ),
  );
}

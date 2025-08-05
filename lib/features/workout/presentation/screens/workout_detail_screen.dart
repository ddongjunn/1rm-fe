import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/presentation/widgets/bottom_navigation.dart';
import '../../../../core/presentation/widgets/app_top_navigation.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/models/workout_record.dart';
import '../providers/workout_history_provider.dart';
import '../providers/workout_provider.dart';

class WorkoutDetailScreen extends HookConsumerWidget {
  final String recordId;

  const WorkoutDetailScreen({
    super.key,
    required this.recordId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 운동 기록 상세 정보 조회
    final workoutDetailAsync = useState<AsyncValue<WorkoutRecord?>>(const AsyncValue.loading());
    
    // 삭제 중 상태
    final isDeleting = useState(false);
    
    // 운동 기록 상세 정보 로드
    useEffect(() {
      Future<void> loadWorkoutDetail() async {
        try {
          final record = await ref.read(workoutHistoryProvider.notifier).getWorkoutDetail(recordId);
          workoutDetailAsync.value = AsyncValue.data(record);
        } catch (e) {
          workoutDetailAsync.value = AsyncValue.error(e, StackTrace.current);
        }
      }
      
      loadWorkoutDetail();
      return null;
    }, [recordId]);
    
    // 기록 삭제 함수
    Future<void> handleDelete() async {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('운동 기록 삭제'),
          content: const Text('이 운동 기록을 삭제하시겠습니까?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('취소'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('삭제'),
              style: TextButton.styleFrom(foregroundColor: Colors.red),
            ),
          ],
        ),
      );
      
      if (confirmed == true) {
        isDeleting.value = true;
        
        try {
          await ref.read(workoutProvider.notifier).deleteWorkoutRecord(recordId);
          
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('운동 기록이 삭제되었습니다')),
            );
            context.pop();
          }
        } catch (e) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: SelectableText.rich(
                  TextSpan(
                    text: '운동 기록 삭제 실패: $e',
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                backgroundColor: AppTheme.errorColor,
              ),
            );
          }
        } finally {
          isDeleting.value = false;
        }
      }
    }
    
    // 기록 수정 함수
    void handleEdit() {
      context.push('/workout-record?recordId=$recordId');
    }
    
    return Scaffold(
      appBar: AppTopNavigation(
        title: '운동 기록 상세',
        actions: [
          // 수정 버튼
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: workoutDetailAsync.value.hasValue ? handleEdit : null,
            tooltip: '수정',
          ),
          // 삭제 버튼
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: (workoutDetailAsync.value.hasValue && !isDeleting.value) ? handleDelete : null,
            tooltip: '삭제',
          ),
        ],
      ),
      bottomNavigationBar: const BottomNavigation(currentIndex: 1),
      body: workoutDetailAsync.value.when(
        data: (record) {
          if (record == null) {
            return const Center(
              child: Text('운동 기록을 찾을 수 없습니다'),
            );
          }
          
          return _buildWorkoutDetail(context, record);
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(
          child: SelectableText.rich(
            TextSpan(
              text: '운동 기록을 불러오는데 실패했습니다: $error',
              style: const TextStyle(color: AppTheme.errorColor),
            ),
          ),
        ),
      ),
    );
  }

  // 운동 기록 상세 정보 위젯
  Widget _buildWorkoutDetail(BuildContext context, WorkoutRecord record) {
    // 날짜 포맷
    final dateFormat = DateFormat('yyyy년 MM월 dd일');
    final formattedDate = dateFormat.format(record.date);
    
    // 최대 1RM 계산
    double maxOneRm = 0;
    for (final set in record.sets) {
      if (set.oneRm > maxOneRm) {
        maxOneRm = set.oneRm;
      }
    }
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 운동 종목 및 날짜
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        '운동 종목',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                      Text(
                        formattedDate,
                        style: const TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    record.exerciseName,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    '최대 1RM',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${maxOneRm.toStringAsFixed(1)}kg',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          
          // 세트 정보
          const Text(
            '세트 정보',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: record.sets.length,
            itemBuilder: (context, index) {
              final set = record.sets[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      // 세트 번호
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Center(
                          child: Text(
                            '${index + 1}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      
                      // 세트 정보
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  '무게',
                                  style: TextStyle(
                                    color: Colors.grey,
                                  ),
                                ),
                                Text(
                                  '${set.weight}kg',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  '횟수',
                                  style: TextStyle(
                                    color: Colors.grey,
                                  ),
                                ),
                                Text(
                                  '${set.reps}회',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  '1RM',
                                  style: TextStyle(
                                    color: Colors.grey,
                                  ),
                                ),
                                Text(
                                  '${set.oneRm.toStringAsFixed(1)}kg',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 16),
          
          // 노트
          if (record.note != null && record.note!.isNotEmpty) ...[
            const Text(
              '노트',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  record.note!,
                  style: const TextStyle(
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/models/workout_record.dart';

part 'workout_history_provider.g.dart';

/// 운동 기록 히스토리 관리 프로바이더
@riverpod
class WorkoutHistory extends _$WorkoutHistory {
  @override
  Future<List<WorkoutRecord>> build() async {
    return _fetchWorkoutHistory();
  }

  /// 운동 기록 히스토리 조회
  Future<List<WorkoutRecord>> _fetchWorkoutHistory() async {
    try {
      // TODO: 실제 API 연동
      await Future.delayed(const Duration(seconds: 1)); // 임시 지연
      
      // 임시 데이터
      return [
        WorkoutRecord(
          id: '1',
          date: DateTime.now().subtract(const Duration(days: 1)),
          exerciseName: '벤치프레스',
          sets: [
            WorkoutSet(weight: 80, reps: 10, calculatedOneRm: 106.7),
            WorkoutSet(weight: 90, reps: 8, calculatedOneRm: 113.4),
            WorkoutSet(weight: 100, reps: 6, calculatedOneRm: 120.0),
          ],
          note: '가슴 운동 좋았음',
          createdAt: DateTime.now().subtract(const Duration(days: 1)),
          updatedAt: DateTime.now().subtract(const Duration(days: 1)),
        ),
        WorkoutRecord(
          id: '2',
          date: DateTime.now().subtract(const Duration(days: 3)),
          exerciseName: '스콰트',
          sets: [
            WorkoutSet(weight: 100, reps: 10, calculatedOneRm: 133.3),
            WorkoutSet(weight: 120, reps: 8, calculatedOneRm: 151.2),
            WorkoutSet(weight: 140, reps: 5, calculatedOneRm: 157.5),
          ],
          note: '하체 운동 힘들었음',
          createdAt: DateTime.now().subtract(const Duration(days: 3)),
          updatedAt: DateTime.now().subtract(const Duration(days: 3)),
        ),
        WorkoutRecord(
          id: '3',
          date: DateTime.now().subtract(const Duration(days: 5)),
          exerciseName: '데드리프트',
          sets: [
            WorkoutSet(weight: 120, reps: 8, calculatedOneRm: 151.2),
            WorkoutSet(weight: 140, reps: 6, calculatedOneRm: 168.0),
            WorkoutSet(weight: 160, reps: 4, calculatedOneRm: 177.8),
          ],
          note: '등 운동 집중해서 했음',
          createdAt: DateTime.now().subtract(const Duration(days: 5)),
          updatedAt: DateTime.now().subtract(const Duration(days: 5)),
        ),
      ];
    } catch (e) {
      throw Exception('운동 기록 조회 실패: $e');
    }
  }

  /// 운동 기록 상세 조회
  Future<WorkoutRecord?> getWorkoutDetail(String recordId) async {
    try {
      // 상태가 로딩 중이면 기다림
      final records = await state.value;
      
      // ID로 기록 찾기
      return records?.firstWhere((record) => record.id == recordId);
    } catch (e) {
      throw Exception('운동 기록 상세 조회 실패: $e');
    }
  }

  /// 운동 기록 새로고침
  Future<void> refreshWorkoutHistory() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _fetchWorkoutHistory());
  }
}

/// 운동 종목별 최대 1RM 조회 프로바이더
@riverpod
Future<Map<String, double>> maxOneRmByExercise(MaxOneRmByExerciseRef ref) async {
  final workoutHistoryAsync = await ref.watch(workoutHistoryProvider.future);
  
  final Map<String, double> maxOneRmMap = {};
  
  for (final record in workoutHistoryAsync) {
    final exerciseName = record.exerciseName;
    
    // 해당 운동의 세트들 중 최대 1RM 찾기
    double maxOneRm = 0;
    for (final set in record.sets) {
      final oneRmValue = set.oneRm;
      if (oneRmValue > maxOneRm) {
        maxOneRm = oneRmValue;
      }
    }
    
    // 이미 기록된 1RM보다 크면 업데이트
    if (!maxOneRmMap.containsKey(exerciseName) || maxOneRm > maxOneRmMap[exerciseName]!) {
      maxOneRmMap[exerciseName] = maxOneRm;
    }
  }
  
  return maxOneRmMap;
}

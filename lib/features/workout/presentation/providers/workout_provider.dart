import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/models/workout_record.dart';

part 'workout_provider.g.dart';

// 운동 기록 상태
class WorkoutState {
  final List<WorkoutRecord> records;
  final bool isLoading;
  final String? error;
  final List<String> exerciseNames; // 운동 종류 목록

  const WorkoutState({
    this.records = const [],
    this.isLoading = false,
    this.error,
    this.exerciseNames = const [
      '벤치 프레스',
      '스쿼트',
      '데드리프트',
      '숄더 프레스',
      '바벨 로우',
      '풀업',
      '딥스',
    ],
  });

  WorkoutState copyWith({
    List<WorkoutRecord>? records,
    bool? isLoading,
    String? error,
    List<String>? exerciseNames,
  }) {
    return WorkoutState(
      records: records ?? this.records,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      exerciseNames: exerciseNames ?? this.exerciseNames,
    );
  }
}

@riverpod
class Workout extends _$Workout {
  @override
  WorkoutState build() {
    return const WorkoutState();
  }

  // 운동 기록 추가
  Future<void> addWorkoutRecord(WorkoutRecord record) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      // TODO: 실제 API 연동
      await Future.delayed(const Duration(seconds: 1)); // 임시 지연

      // 임시 ID 생성 (실제로는 서버에서 생성)
      final newRecord = record.copyWith(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      state = state.copyWith(
        records: [...state.records, newRecord],
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: '운동 기록 추가에 실패했습니다: ${e.toString()}',
      );
      rethrow;
    }
  }

  // 운동 기록 수정
  Future<void> updateWorkoutRecord(WorkoutRecord record) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      // TODO: 실제 API 연동
      await Future.delayed(const Duration(seconds: 1)); // 임시 지연

      final updatedRecord = record.copyWith(updatedAt: DateTime.now());
      final updatedRecords = state.records.map((r) {
        return r.id == record.id ? updatedRecord : r;
      }).toList();

      state = state.copyWith(
        records: updatedRecords,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: '운동 기록 수정에 실패했습니다: ${e.toString()}',
      );
      rethrow;
    }
  }

  // 운동 기록 삭제 (소프트 삭제)
  Future<void> deleteWorkoutRecord(String id) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      // TODO: 실제 API 연동
      await Future.delayed(const Duration(seconds: 1)); // 임시 지연

      final updatedRecords = state.records.map((r) {
        return r.id == id ? r.copyWith(isDeleted: true) : r;
      }).toList();

      state = state.copyWith(
        records: updatedRecords,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: '운동 기록 삭제에 실패했습니다: ${e.toString()}',
      );
      rethrow;
    }
  }

  // 운동 종류 추가
  void addExerciseName(String name) {
    if (!state.exerciseNames.contains(name)) {
      state = state.copyWith(
        exerciseNames: [...state.exerciseNames, name],
      );
    }
  }
}

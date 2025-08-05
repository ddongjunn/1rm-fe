import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'workout_record.freezed.dart';
part 'workout_record.g.dart';

@freezed
class WorkoutRecord with _$WorkoutRecord {
  const factory WorkoutRecord({
    String? id,
    required String exerciseName,
    required List<WorkoutSet> sets,
    required DateTime date,
    String? note,
    @Default(false) bool isDeleted,
    String? imagePath,  // 로컬 파일 경로 또는 서버 URL
    String? videoPath,  // 로컬 파일 경로 또는 서버 URL
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _WorkoutRecord;

  factory WorkoutRecord.fromJson(Map<String, dynamic> json) => _$WorkoutRecordFromJson(json);
}

// WorkoutRecord 확장 메서드
extension WorkoutRecordExtension on WorkoutRecord {
  bool get hasMedia => imagePath != null || videoPath != null;
}

@freezed
class WorkoutSet with _$WorkoutSet {
  const factory WorkoutSet({
    required double weight,
    required int reps,
    double? calculatedOneRm,
    double? manualOneRm,
  }) = _WorkoutSet;

  factory WorkoutSet.fromJson(Map<String, dynamic> json) => _$WorkoutSetFromJson(json);
  
  @override
  String toString() => 'WorkoutSet(weight: $weight, reps: $reps, oneRm: $oneRm)';
}

// oneRm getter 확장 메서드 추가
extension WorkoutSetExtension on WorkoutSet {
  double get oneRm => manualOneRm ?? calculatedOneRm ?? calculateOneRm(weight, reps);
}

// 1RM 계산 공식 (Brzycki 공식)
double calculateOneRm(double weight, int reps) {
  if (reps <= 0) return 0;
  return weight * (36 / (37 - reps));
}

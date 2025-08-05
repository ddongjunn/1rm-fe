// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workout_history_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$maxOneRmByExerciseHash() =>
    r'7f73f18cb97a8453390b4e37494527806aabd412';

/// 운동 종목별 최대 1RM 조회 프로바이더
///
/// Copied from [maxOneRmByExercise].
@ProviderFor(maxOneRmByExercise)
final maxOneRmByExerciseProvider =
    AutoDisposeFutureProvider<Map<String, double>>.internal(
      maxOneRmByExercise,
      name: r'maxOneRmByExerciseProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$maxOneRmByExerciseHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef MaxOneRmByExerciseRef =
    AutoDisposeFutureProviderRef<Map<String, double>>;
String _$workoutHistoryHash() => r'bcfde0959e95983e3823fb7562ba2faf1bde0664';

/// 운동 기록 히스토리 관리 프로바이더
///
/// Copied from [WorkoutHistory].
@ProviderFor(WorkoutHistory)
final workoutHistoryProvider =
    AutoDisposeAsyncNotifierProvider<
      WorkoutHistory,
      List<WorkoutRecord>
    >.internal(
      WorkoutHistory.new,
      name: r'workoutHistoryProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$workoutHistoryHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$WorkoutHistory = AutoDisposeAsyncNotifier<List<WorkoutRecord>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package

import 'dart:math';

import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../workout/domain/models/workout_record.dart';
import '../../../workout/presentation/providers/workout_history_provider.dart';

part 'analysis_provider.g.dart';

// 분석 데이터 모델
class AnalysisData {
  final Map<String, List<OneRmPoint>> oneRmTrends;
  final Map<String, double> maxOneRms;
  final Map<String, int> workoutCounts;
  final int totalWorkouts;
  final DateTime? firstWorkoutDate;
  final DateTime? lastWorkoutDate;

  const AnalysisData({
    this.oneRmTrends = const {},
    this.maxOneRms = const {},
    this.workoutCounts = const {},
    this.totalWorkouts = 0,
    this.firstWorkoutDate,
    this.lastWorkoutDate,
  });

  AnalysisData copyWith({
    Map<String, List<OneRmPoint>>? oneRmTrends,
    Map<String, double>? maxOneRms,
    Map<String, int>? workoutCounts,
    int? totalWorkouts,
    DateTime? firstWorkoutDate,
    DateTime? lastWorkoutDate,
  }) {
    return AnalysisData(
      oneRmTrends: oneRmTrends ?? this.oneRmTrends,
      maxOneRms: maxOneRms ?? this.maxOneRms,
      workoutCounts: workoutCounts ?? this.workoutCounts,
      totalWorkouts: totalWorkouts ?? this.totalWorkouts,
      firstWorkoutDate: firstWorkoutDate ?? this.firstWorkoutDate,
      lastWorkoutDate: lastWorkoutDate ?? this.lastWorkoutDate,
    );
  }
}

// 1RM 추세 데이터 포인트
class OneRmPoint {
  final DateTime date;
  final double oneRm;

  const OneRmPoint({
    required this.date,
    required this.oneRm,
  });
}

// 기간 필터 옵션
enum PeriodFilter {
  threeMonths('3개월', 3),
  sixMonths('6개월', 6),
  nineMonths('9개월', 9),
  twelveMonths('12개월', 12);

  final String label;
  final int months;

  const PeriodFilter(this.label, this.months);

  DateTime getStartDate() {
    return DateTime.now().subtract(Duration(days: 30 * months));
  }
}

// 분석 상태
class AnalysisState {
  final AnalysisData data;
  final bool isLoading;
  final String? error;
  final String selectedExercise;
  final DateTimeRange? dateRange;
  final PeriodFilter selectedPeriod;
  final bool isUsingDemoData;

  const AnalysisState({
    this.data = const AnalysisData(),
    this.isLoading = false,
    this.error,
    this.selectedExercise = '',
    this.dateRange,
    this.selectedPeriod = PeriodFilter.threeMonths,
    this.isUsingDemoData = false,
  });

  AnalysisState copyWith({
    AnalysisData? data,
    bool? isLoading,
    String? error,
    String? selectedExercise,
    DateTimeRange? dateRange,
    PeriodFilter? selectedPeriod,
    bool? isUsingDemoData,
  }) {
    return AnalysisState(
      data: data ?? this.data,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      selectedExercise: selectedExercise ?? this.selectedExercise,
      dateRange: dateRange ?? this.dateRange,
      selectedPeriod: selectedPeriod ?? this.selectedPeriod,
      isUsingDemoData: isUsingDemoData ?? this.isUsingDemoData,
    );
  }
}

@riverpod
class Analysis extends _$Analysis {
  @override
  AnalysisState build() {
    // 초기 상태 설정 후 데이터 로드
    Future.microtask(() => _loadAnalysisData());
    return const AnalysisState(isLoading: true, isUsingDemoData: true);
  }

  // 분석 데이터 로드
  Future<void> _loadAnalysisData() async {
    state = state.copyWith(isLoading: true, error: null);

    // 임시 데이터 사용 시
    if (state.isUsingDemoData) {
      generateAndSetDemoData();
      return;
    }
    
    try {
      // 운동 기록 데이터 가져오기
      final workoutHistoryAsync = await ref.read(workoutHistoryProvider.future);
      final records = workoutHistoryAsync.where((record) => !record.isDeleted).toList();

      if (records.isEmpty) {
        state = state.copyWith(
          data: const AnalysisData(),
          isLoading: false,
          selectedExercise: '',
        );
        return;
      }

      // 운동 종류별 1RM 추세 데이터
      final Map<String, List<OneRmPoint>> oneRmTrends = {};
      
      // 운동 종류별 최대 1RM
      final Map<String, double> maxOneRms = {};
      
      // 운동 종류별 운동 횟수
      final Map<String, int> workoutCounts = {};
      
      // 첫 운동일과 마지막 운동일
      DateTime? firstWorkoutDate;
      DateTime? lastWorkoutDate;
      
      // 데이터 처리
      for (final record in records) {
        // 운동 종류별 카운트 증가
        workoutCounts.update(
          record.exerciseName,
          (value) => value + 1,
          ifAbsent: () => 1,
        );
        
        // 운동 날짜 업데이트
        if (firstWorkoutDate == null || record.date.isBefore(firstWorkoutDate)) {
          firstWorkoutDate = record.date;
        }
        
        if (lastWorkoutDate == null || record.date.isAfter(lastWorkoutDate)) {
          lastWorkoutDate = record.date;
        }
        
        // 최대 1RM 계산
        double maxOneRm = 0;
        for (final set in record.sets) {
          if (set.oneRm > maxOneRm) {
            maxOneRm = set.oneRm;
          }
        }
        
        // 운동 종류별 최대 1RM 업데이트
        if (!maxOneRms.containsKey(record.exerciseName) || 
            maxOneRm > maxOneRms[record.exerciseName]!) {
          maxOneRms[record.exerciseName] = maxOneRm;
        }
        
        // 1RM 추세 데이터 추가
        oneRmTrends.update(
          record.exerciseName,
          (points) {
            points.add(OneRmPoint(date: record.date, oneRm: maxOneRm));
            return points..sort((a, b) => a.date.compareTo(b.date));
          },
          ifAbsent: () => [OneRmPoint(date: record.date, oneRm: maxOneRm)],
        );
      }
      
      // 선택된 운동 종류 설정 (기본값: 가장 많이 한 운동)
      String selectedExercise = '';
      if (workoutCounts.isNotEmpty) {
        selectedExercise = workoutCounts.entries
            .reduce((a, b) => a.value > b.value ? a : b)
            .key;
      }
      
      // 분석 데이터 업데이트
      state = state.copyWith(
        data: AnalysisData(
          oneRmTrends: oneRmTrends,
          maxOneRms: maxOneRms,
          workoutCounts: workoutCounts,
          totalWorkouts: records.length,
          firstWorkoutDate: firstWorkoutDate,
          lastWorkoutDate: lastWorkoutDate,
        ),
        isLoading: false,
        selectedExercise: selectedExercise,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: '분석 데이터를 불러오는데 실패했습니다: ${e.toString()}',
      );
    }
  }
  
  // 선택된 운동 변경
  void setSelectedExercise(String exerciseName) {
    state = state.copyWith(selectedExercise: exerciseName);
  }
  
  // 날짜 범위 변경
  void setDateRange(DateTimeRange range) {
    state = state.copyWith(dateRange: range);
  }
  
  // 기간 필터 변경
  void setPeriodFilter(PeriodFilter period) {
    state = state.copyWith(selectedPeriod: period);
    _loadAnalysisData();
  }
  
  // 데이터 새로고침
  Future<void> refreshData() async {
    await _loadAnalysisData();
  }
  
  // 임시 데이터 생성
  List<OneRmPoint> _generateDemoData(String exerciseName, DateTime startDate, DateTime endDate) {
    final random = Random();
    final points = <OneRmPoint>[];
    
    // 운동 종류별 기본 1RM 설정
    double baseOneRm;
    double progressRate;
    
    switch (exerciseName) {
      case '벤치 프레스':
        baseOneRm = 80.0;
        progressRate = 0.8;
        break;
      case '스쿼트':
        baseOneRm = 100.0;
        progressRate = 1.0;
        break;
      case '데드리프트':
        baseOneRm = 120.0;
        progressRate = 1.2;
        break;
      case '오버헤드 프레스':
        baseOneRm = 50.0;
        progressRate = 0.5;
        break;
      default:
        baseOneRm = 60.0;
        progressRate = 0.6;
    }
    
    // 날짜 간격 계산 (일주일에 한 번 운동)
    final days = endDate.difference(startDate).inDays;
    final weekCount = days ~/ 7;
    
    for (int i = 0; i <= weekCount; i++) {
      final date = startDate.add(Duration(days: i * 7));
      if (date.isAfter(endDate)) break;
      
      // 랜덤 변동 (-1.0 ~ +3.0)
      final variation = (random.nextDouble() * 4.0) - 1.0;
      
      // 기본 진행 + 랜덤 변동
      final oneRm = baseOneRm + (i * progressRate) + variation;
      
      points.add(OneRmPoint(date: date, oneRm: oneRm));
    }
    
    return points;
  }
  
  // 임시 데이터 생성 및 설정
  void generateAndSetDemoData() {
    final now = DateTime.now();
    final startDate = state.selectedPeriod.getStartDate();
    
    // 운동 종류별 1RM 추세 데이터
    final Map<String, List<OneRmPoint>> oneRmTrends = {
      '벤치 프레스': _generateDemoData('벤치 프레스', startDate, now),
      '스쿼트': _generateDemoData('스쿼트', startDate, now),
      '데드리프트': _generateDemoData('데드리프트', startDate, now),
      '오버헤드 프레스': _generateDemoData('오버헤드 프레스', startDate, now),
      '바벨 로우': _generateDemoData('바벨 로우', startDate, now),
    };
    
    // 운동 종류별 최대 1RM
    final Map<String, double> maxOneRms = {};
    
    // 운동 종류별 운동 횟수
    final Map<String, int> workoutCounts = {};
    
    // 최대 1RM과 운동 횟수 계산
    oneRmTrends.forEach((exercise, points) {
      workoutCounts[exercise] = points.length;
      
      double maxOneRm = 0;
      for (final point in points) {
        if (point.oneRm > maxOneRm) {
          maxOneRm = point.oneRm;
        }
      }
      
      maxOneRms[exercise] = maxOneRm;
    });
    
    // 총 운동 횟수
    final totalWorkouts = workoutCounts.values.fold(0, (sum, count) => sum + count);
    
    // 분석 데이터 업데이트
    state = state.copyWith(
      data: AnalysisData(
        oneRmTrends: oneRmTrends,
        maxOneRms: maxOneRms,
        workoutCounts: workoutCounts,
        totalWorkouts: totalWorkouts,
        firstWorkoutDate: startDate,
        lastWorkoutDate: now,
      ),
      isLoading: false,
      selectedExercise: '벤치 프레스',
      isUsingDemoData: true,
    );
  }
}

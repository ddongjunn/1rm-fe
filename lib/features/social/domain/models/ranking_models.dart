import 'package:freezed_annotation/freezed_annotation.dart';

part 'ranking_models.freezed.dart';
part 'ranking_models.g.dart';

@freezed
class UserRanking with _$UserRanking {
  const factory UserRanking({
    required String userId,
    required String username,
    required String displayName,
    String? profileImageUrl,
    required String exerciseName,
    required double maxWeight,
    required int reps,
    required double oneRm,
    DateTime? achievedAt,
    @Default(false) bool isCurrentUser,
  }) = _UserRanking;

  factory UserRanking.fromJson(Map<String, dynamic> json) => _$UserRankingFromJson(json);
}

@freezed
class RankingFilter with _$RankingFilter {
  const factory RankingFilter({
    @Default('벤치프레스') String exerciseName,
    @Default(RankingTimeRange.allTime) RankingTimeRange timeRange,
    @Default(RankingType.oneRm) RankingType rankingType,
  }) = _RankingFilter;

  factory RankingFilter.fromJson(Map<String, dynamic> json) => _$RankingFilterFromJson(json);
}

enum RankingTimeRange {
  week,
  month,
  threeMonths,
  sixMonths,
  year,
  allTime,
}

enum RankingType {
  oneRm,
  volume,
  frequency,
}

extension RankingTimeRangeExtension on RankingTimeRange {
  String get displayName {
    switch (this) {
      case RankingTimeRange.week:
        return '이번 주';
      case RankingTimeRange.month:
        return '이번 달';
      case RankingTimeRange.threeMonths:
        return '최근 3개월';
      case RankingTimeRange.sixMonths:
        return '최근 6개월';
      case RankingTimeRange.year:
        return '최근 1년';
      case RankingTimeRange.allTime:
        return '전체 기간';
    }
  }
  
  DateTime get startDate {
    final now = DateTime.now();
    switch (this) {
      case RankingTimeRange.week:
        return DateTime(now.year, now.month, now.day - now.weekday + 1);
      case RankingTimeRange.month:
        return DateTime(now.year, now.month, 1);
      case RankingTimeRange.threeMonths:
        return DateTime(now.year, now.month - 3, now.day);
      case RankingTimeRange.sixMonths:
        return DateTime(now.year, now.month - 6, now.day);
      case RankingTimeRange.year:
        return DateTime(now.year - 1, now.month, now.day);
      case RankingTimeRange.allTime:
        return DateTime(2000);
    }
  }
}

extension RankingTypeExtension on RankingType {
  String get displayName {
    switch (this) {
      case RankingType.oneRm:
        return '최대 중량 (1RM)';
      case RankingType.volume:
        return '총 볼륨';
      case RankingType.frequency:
        return '운동 빈도';
    }
  }
}

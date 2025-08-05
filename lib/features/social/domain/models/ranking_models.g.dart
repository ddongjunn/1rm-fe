// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ranking_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserRankingImpl _$$UserRankingImplFromJson(Map<String, dynamic> json) =>
    _$UserRankingImpl(
      userId: json['userId'] as String,
      username: json['username'] as String,
      displayName: json['displayName'] as String,
      profileImageUrl: json['profileImageUrl'] as String?,
      exerciseName: json['exerciseName'] as String,
      maxWeight: (json['maxWeight'] as num).toDouble(),
      reps: (json['reps'] as num).toInt(),
      oneRm: (json['oneRm'] as num).toDouble(),
      achievedAt: json['achievedAt'] == null
          ? null
          : DateTime.parse(json['achievedAt'] as String),
      isCurrentUser: json['isCurrentUser'] as bool? ?? false,
    );

Map<String, dynamic> _$$UserRankingImplToJson(_$UserRankingImpl instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'username': instance.username,
      'displayName': instance.displayName,
      'profileImageUrl': instance.profileImageUrl,
      'exerciseName': instance.exerciseName,
      'maxWeight': instance.maxWeight,
      'reps': instance.reps,
      'oneRm': instance.oneRm,
      'achievedAt': instance.achievedAt?.toIso8601String(),
      'isCurrentUser': instance.isCurrentUser,
    };

_$RankingFilterImpl _$$RankingFilterImplFromJson(Map<String, dynamic> json) =>
    _$RankingFilterImpl(
      exerciseName: json['exerciseName'] as String? ?? '벤치프레스',
      timeRange:
          $enumDecodeNullable(_$RankingTimeRangeEnumMap, json['timeRange']) ??
          RankingTimeRange.allTime,
      rankingType:
          $enumDecodeNullable(_$RankingTypeEnumMap, json['rankingType']) ??
          RankingType.oneRm,
    );

Map<String, dynamic> _$$RankingFilterImplToJson(_$RankingFilterImpl instance) =>
    <String, dynamic>{
      'exerciseName': instance.exerciseName,
      'timeRange': _$RankingTimeRangeEnumMap[instance.timeRange]!,
      'rankingType': _$RankingTypeEnumMap[instance.rankingType]!,
    };

const _$RankingTimeRangeEnumMap = {
  RankingTimeRange.week: 'week',
  RankingTimeRange.month: 'month',
  RankingTimeRange.threeMonths: 'threeMonths',
  RankingTimeRange.sixMonths: 'sixMonths',
  RankingTimeRange.year: 'year',
  RankingTimeRange.allTime: 'allTime',
};

const _$RankingTypeEnumMap = {
  RankingType.oneRm: 'oneRm',
  RankingType.volume: 'volume',
  RankingType.frequency: 'frequency',
};

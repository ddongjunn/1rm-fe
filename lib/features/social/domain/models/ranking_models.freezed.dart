// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ranking_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

UserRanking _$UserRankingFromJson(Map<String, dynamic> json) {
  return _UserRanking.fromJson(json);
}

/// @nodoc
mixin _$UserRanking {
  String get userId => throw _privateConstructorUsedError;
  String get username => throw _privateConstructorUsedError;
  String get displayName => throw _privateConstructorUsedError;
  String? get profileImageUrl => throw _privateConstructorUsedError;
  String get exerciseName => throw _privateConstructorUsedError;
  double get maxWeight => throw _privateConstructorUsedError;
  int get reps => throw _privateConstructorUsedError;
  double get oneRm => throw _privateConstructorUsedError;
  DateTime? get achievedAt => throw _privateConstructorUsedError;
  bool get isCurrentUser => throw _privateConstructorUsedError;

  /// Serializes this UserRanking to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserRanking
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserRankingCopyWith<UserRanking> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserRankingCopyWith<$Res> {
  factory $UserRankingCopyWith(
    UserRanking value,
    $Res Function(UserRanking) then,
  ) = _$UserRankingCopyWithImpl<$Res, UserRanking>;
  @useResult
  $Res call({
    String userId,
    String username,
    String displayName,
    String? profileImageUrl,
    String exerciseName,
    double maxWeight,
    int reps,
    double oneRm,
    DateTime? achievedAt,
    bool isCurrentUser,
  });
}

/// @nodoc
class _$UserRankingCopyWithImpl<$Res, $Val extends UserRanking>
    implements $UserRankingCopyWith<$Res> {
  _$UserRankingCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserRanking
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? username = null,
    Object? displayName = null,
    Object? profileImageUrl = freezed,
    Object? exerciseName = null,
    Object? maxWeight = null,
    Object? reps = null,
    Object? oneRm = null,
    Object? achievedAt = freezed,
    Object? isCurrentUser = null,
  }) {
    return _then(
      _value.copyWith(
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            username: null == username
                ? _value.username
                : username // ignore: cast_nullable_to_non_nullable
                      as String,
            displayName: null == displayName
                ? _value.displayName
                : displayName // ignore: cast_nullable_to_non_nullable
                      as String,
            profileImageUrl: freezed == profileImageUrl
                ? _value.profileImageUrl
                : profileImageUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            exerciseName: null == exerciseName
                ? _value.exerciseName
                : exerciseName // ignore: cast_nullable_to_non_nullable
                      as String,
            maxWeight: null == maxWeight
                ? _value.maxWeight
                : maxWeight // ignore: cast_nullable_to_non_nullable
                      as double,
            reps: null == reps
                ? _value.reps
                : reps // ignore: cast_nullable_to_non_nullable
                      as int,
            oneRm: null == oneRm
                ? _value.oneRm
                : oneRm // ignore: cast_nullable_to_non_nullable
                      as double,
            achievedAt: freezed == achievedAt
                ? _value.achievedAt
                : achievedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            isCurrentUser: null == isCurrentUser
                ? _value.isCurrentUser
                : isCurrentUser // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UserRankingImplCopyWith<$Res>
    implements $UserRankingCopyWith<$Res> {
  factory _$$UserRankingImplCopyWith(
    _$UserRankingImpl value,
    $Res Function(_$UserRankingImpl) then,
  ) = __$$UserRankingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String userId,
    String username,
    String displayName,
    String? profileImageUrl,
    String exerciseName,
    double maxWeight,
    int reps,
    double oneRm,
    DateTime? achievedAt,
    bool isCurrentUser,
  });
}

/// @nodoc
class __$$UserRankingImplCopyWithImpl<$Res>
    extends _$UserRankingCopyWithImpl<$Res, _$UserRankingImpl>
    implements _$$UserRankingImplCopyWith<$Res> {
  __$$UserRankingImplCopyWithImpl(
    _$UserRankingImpl _value,
    $Res Function(_$UserRankingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UserRanking
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? username = null,
    Object? displayName = null,
    Object? profileImageUrl = freezed,
    Object? exerciseName = null,
    Object? maxWeight = null,
    Object? reps = null,
    Object? oneRm = null,
    Object? achievedAt = freezed,
    Object? isCurrentUser = null,
  }) {
    return _then(
      _$UserRankingImpl(
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        username: null == username
            ? _value.username
            : username // ignore: cast_nullable_to_non_nullable
                  as String,
        displayName: null == displayName
            ? _value.displayName
            : displayName // ignore: cast_nullable_to_non_nullable
                  as String,
        profileImageUrl: freezed == profileImageUrl
            ? _value.profileImageUrl
            : profileImageUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        exerciseName: null == exerciseName
            ? _value.exerciseName
            : exerciseName // ignore: cast_nullable_to_non_nullable
                  as String,
        maxWeight: null == maxWeight
            ? _value.maxWeight
            : maxWeight // ignore: cast_nullable_to_non_nullable
                  as double,
        reps: null == reps
            ? _value.reps
            : reps // ignore: cast_nullable_to_non_nullable
                  as int,
        oneRm: null == oneRm
            ? _value.oneRm
            : oneRm // ignore: cast_nullable_to_non_nullable
                  as double,
        achievedAt: freezed == achievedAt
            ? _value.achievedAt
            : achievedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        isCurrentUser: null == isCurrentUser
            ? _value.isCurrentUser
            : isCurrentUser // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UserRankingImpl implements _UserRanking {
  const _$UserRankingImpl({
    required this.userId,
    required this.username,
    required this.displayName,
    this.profileImageUrl,
    required this.exerciseName,
    required this.maxWeight,
    required this.reps,
    required this.oneRm,
    this.achievedAt,
    this.isCurrentUser = false,
  });

  factory _$UserRankingImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserRankingImplFromJson(json);

  @override
  final String userId;
  @override
  final String username;
  @override
  final String displayName;
  @override
  final String? profileImageUrl;
  @override
  final String exerciseName;
  @override
  final double maxWeight;
  @override
  final int reps;
  @override
  final double oneRm;
  @override
  final DateTime? achievedAt;
  @override
  @JsonKey()
  final bool isCurrentUser;

  @override
  String toString() {
    return 'UserRanking(userId: $userId, username: $username, displayName: $displayName, profileImageUrl: $profileImageUrl, exerciseName: $exerciseName, maxWeight: $maxWeight, reps: $reps, oneRm: $oneRm, achievedAt: $achievedAt, isCurrentUser: $isCurrentUser)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserRankingImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.profileImageUrl, profileImageUrl) ||
                other.profileImageUrl == profileImageUrl) &&
            (identical(other.exerciseName, exerciseName) ||
                other.exerciseName == exerciseName) &&
            (identical(other.maxWeight, maxWeight) ||
                other.maxWeight == maxWeight) &&
            (identical(other.reps, reps) || other.reps == reps) &&
            (identical(other.oneRm, oneRm) || other.oneRm == oneRm) &&
            (identical(other.achievedAt, achievedAt) ||
                other.achievedAt == achievedAt) &&
            (identical(other.isCurrentUser, isCurrentUser) ||
                other.isCurrentUser == isCurrentUser));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    userId,
    username,
    displayName,
    profileImageUrl,
    exerciseName,
    maxWeight,
    reps,
    oneRm,
    achievedAt,
    isCurrentUser,
  );

  /// Create a copy of UserRanking
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserRankingImplCopyWith<_$UserRankingImpl> get copyWith =>
      __$$UserRankingImplCopyWithImpl<_$UserRankingImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserRankingImplToJson(this);
  }
}

abstract class _UserRanking implements UserRanking {
  const factory _UserRanking({
    required final String userId,
    required final String username,
    required final String displayName,
    final String? profileImageUrl,
    required final String exerciseName,
    required final double maxWeight,
    required final int reps,
    required final double oneRm,
    final DateTime? achievedAt,
    final bool isCurrentUser,
  }) = _$UserRankingImpl;

  factory _UserRanking.fromJson(Map<String, dynamic> json) =
      _$UserRankingImpl.fromJson;

  @override
  String get userId;
  @override
  String get username;
  @override
  String get displayName;
  @override
  String? get profileImageUrl;
  @override
  String get exerciseName;
  @override
  double get maxWeight;
  @override
  int get reps;
  @override
  double get oneRm;
  @override
  DateTime? get achievedAt;
  @override
  bool get isCurrentUser;

  /// Create a copy of UserRanking
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserRankingImplCopyWith<_$UserRankingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RankingFilter _$RankingFilterFromJson(Map<String, dynamic> json) {
  return _RankingFilter.fromJson(json);
}

/// @nodoc
mixin _$RankingFilter {
  String get exerciseName => throw _privateConstructorUsedError;
  RankingTimeRange get timeRange => throw _privateConstructorUsedError;
  RankingType get rankingType => throw _privateConstructorUsedError;

  /// Serializes this RankingFilter to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RankingFilter
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RankingFilterCopyWith<RankingFilter> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RankingFilterCopyWith<$Res> {
  factory $RankingFilterCopyWith(
    RankingFilter value,
    $Res Function(RankingFilter) then,
  ) = _$RankingFilterCopyWithImpl<$Res, RankingFilter>;
  @useResult
  $Res call({
    String exerciseName,
    RankingTimeRange timeRange,
    RankingType rankingType,
  });
}

/// @nodoc
class _$RankingFilterCopyWithImpl<$Res, $Val extends RankingFilter>
    implements $RankingFilterCopyWith<$Res> {
  _$RankingFilterCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RankingFilter
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? exerciseName = null,
    Object? timeRange = null,
    Object? rankingType = null,
  }) {
    return _then(
      _value.copyWith(
            exerciseName: null == exerciseName
                ? _value.exerciseName
                : exerciseName // ignore: cast_nullable_to_non_nullable
                      as String,
            timeRange: null == timeRange
                ? _value.timeRange
                : timeRange // ignore: cast_nullable_to_non_nullable
                      as RankingTimeRange,
            rankingType: null == rankingType
                ? _value.rankingType
                : rankingType // ignore: cast_nullable_to_non_nullable
                      as RankingType,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RankingFilterImplCopyWith<$Res>
    implements $RankingFilterCopyWith<$Res> {
  factory _$$RankingFilterImplCopyWith(
    _$RankingFilterImpl value,
    $Res Function(_$RankingFilterImpl) then,
  ) = __$$RankingFilterImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String exerciseName,
    RankingTimeRange timeRange,
    RankingType rankingType,
  });
}

/// @nodoc
class __$$RankingFilterImplCopyWithImpl<$Res>
    extends _$RankingFilterCopyWithImpl<$Res, _$RankingFilterImpl>
    implements _$$RankingFilterImplCopyWith<$Res> {
  __$$RankingFilterImplCopyWithImpl(
    _$RankingFilterImpl _value,
    $Res Function(_$RankingFilterImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RankingFilter
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? exerciseName = null,
    Object? timeRange = null,
    Object? rankingType = null,
  }) {
    return _then(
      _$RankingFilterImpl(
        exerciseName: null == exerciseName
            ? _value.exerciseName
            : exerciseName // ignore: cast_nullable_to_non_nullable
                  as String,
        timeRange: null == timeRange
            ? _value.timeRange
            : timeRange // ignore: cast_nullable_to_non_nullable
                  as RankingTimeRange,
        rankingType: null == rankingType
            ? _value.rankingType
            : rankingType // ignore: cast_nullable_to_non_nullable
                  as RankingType,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RankingFilterImpl implements _RankingFilter {
  const _$RankingFilterImpl({
    this.exerciseName = '벤치프레스',
    this.timeRange = RankingTimeRange.allTime,
    this.rankingType = RankingType.oneRm,
  });

  factory _$RankingFilterImpl.fromJson(Map<String, dynamic> json) =>
      _$$RankingFilterImplFromJson(json);

  @override
  @JsonKey()
  final String exerciseName;
  @override
  @JsonKey()
  final RankingTimeRange timeRange;
  @override
  @JsonKey()
  final RankingType rankingType;

  @override
  String toString() {
    return 'RankingFilter(exerciseName: $exerciseName, timeRange: $timeRange, rankingType: $rankingType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RankingFilterImpl &&
            (identical(other.exerciseName, exerciseName) ||
                other.exerciseName == exerciseName) &&
            (identical(other.timeRange, timeRange) ||
                other.timeRange == timeRange) &&
            (identical(other.rankingType, rankingType) ||
                other.rankingType == rankingType));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, exerciseName, timeRange, rankingType);

  /// Create a copy of RankingFilter
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RankingFilterImplCopyWith<_$RankingFilterImpl> get copyWith =>
      __$$RankingFilterImplCopyWithImpl<_$RankingFilterImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RankingFilterImplToJson(this);
  }
}

abstract class _RankingFilter implements RankingFilter {
  const factory _RankingFilter({
    final String exerciseName,
    final RankingTimeRange timeRange,
    final RankingType rankingType,
  }) = _$RankingFilterImpl;

  factory _RankingFilter.fromJson(Map<String, dynamic> json) =
      _$RankingFilterImpl.fromJson;

  @override
  String get exerciseName;
  @override
  RankingTimeRange get timeRange;
  @override
  RankingType get rankingType;

  /// Create a copy of RankingFilter
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RankingFilterImplCopyWith<_$RankingFilterImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workout_record.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

WorkoutRecord _$WorkoutRecordFromJson(Map<String, dynamic> json) {
  return _WorkoutRecord.fromJson(json);
}

/// @nodoc
mixin _$WorkoutRecord {
  String? get id => throw _privateConstructorUsedError;
  String get exerciseName => throw _privateConstructorUsedError;
  List<WorkoutSet> get sets => throw _privateConstructorUsedError;
  DateTime get date => throw _privateConstructorUsedError;
  String? get note => throw _privateConstructorUsedError;
  bool get isDeleted => throw _privateConstructorUsedError;
  String? get imagePath =>
      throw _privateConstructorUsedError; // 로컬 파일 경로 또는 서버 URL
  String? get videoPath =>
      throw _privateConstructorUsedError; // 로컬 파일 경로 또는 서버 URL
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this WorkoutRecord to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WorkoutRecord
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorkoutRecordCopyWith<WorkoutRecord> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkoutRecordCopyWith<$Res> {
  factory $WorkoutRecordCopyWith(
    WorkoutRecord value,
    $Res Function(WorkoutRecord) then,
  ) = _$WorkoutRecordCopyWithImpl<$Res, WorkoutRecord>;
  @useResult
  $Res call({
    String? id,
    String exerciseName,
    List<WorkoutSet> sets,
    DateTime date,
    String? note,
    bool isDeleted,
    String? imagePath,
    String? videoPath,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$WorkoutRecordCopyWithImpl<$Res, $Val extends WorkoutRecord>
    implements $WorkoutRecordCopyWith<$Res> {
  _$WorkoutRecordCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkoutRecord
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? exerciseName = null,
    Object? sets = null,
    Object? date = null,
    Object? note = freezed,
    Object? isDeleted = null,
    Object? imagePath = freezed,
    Object? videoPath = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String?,
            exerciseName: null == exerciseName
                ? _value.exerciseName
                : exerciseName // ignore: cast_nullable_to_non_nullable
                      as String,
            sets: null == sets
                ? _value.sets
                : sets // ignore: cast_nullable_to_non_nullable
                      as List<WorkoutSet>,
            date: null == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            note: freezed == note
                ? _value.note
                : note // ignore: cast_nullable_to_non_nullable
                      as String?,
            isDeleted: null == isDeleted
                ? _value.isDeleted
                : isDeleted // ignore: cast_nullable_to_non_nullable
                      as bool,
            imagePath: freezed == imagePath
                ? _value.imagePath
                : imagePath // ignore: cast_nullable_to_non_nullable
                      as String?,
            videoPath: freezed == videoPath
                ? _value.videoPath
                : videoPath // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WorkoutRecordImplCopyWith<$Res>
    implements $WorkoutRecordCopyWith<$Res> {
  factory _$$WorkoutRecordImplCopyWith(
    _$WorkoutRecordImpl value,
    $Res Function(_$WorkoutRecordImpl) then,
  ) = __$$WorkoutRecordImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? id,
    String exerciseName,
    List<WorkoutSet> sets,
    DateTime date,
    String? note,
    bool isDeleted,
    String? imagePath,
    String? videoPath,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$WorkoutRecordImplCopyWithImpl<$Res>
    extends _$WorkoutRecordCopyWithImpl<$Res, _$WorkoutRecordImpl>
    implements _$$WorkoutRecordImplCopyWith<$Res> {
  __$$WorkoutRecordImplCopyWithImpl(
    _$WorkoutRecordImpl _value,
    $Res Function(_$WorkoutRecordImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WorkoutRecord
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? exerciseName = null,
    Object? sets = null,
    Object? date = null,
    Object? note = freezed,
    Object? isDeleted = null,
    Object? imagePath = freezed,
    Object? videoPath = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$WorkoutRecordImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        exerciseName: null == exerciseName
            ? _value.exerciseName
            : exerciseName // ignore: cast_nullable_to_non_nullable
                  as String,
        sets: null == sets
            ? _value._sets
            : sets // ignore: cast_nullable_to_non_nullable
                  as List<WorkoutSet>,
        date: null == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        note: freezed == note
            ? _value.note
            : note // ignore: cast_nullable_to_non_nullable
                  as String?,
        isDeleted: null == isDeleted
            ? _value.isDeleted
            : isDeleted // ignore: cast_nullable_to_non_nullable
                  as bool,
        imagePath: freezed == imagePath
            ? _value.imagePath
            : imagePath // ignore: cast_nullable_to_non_nullable
                  as String?,
        videoPath: freezed == videoPath
            ? _value.videoPath
            : videoPath // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WorkoutRecordImpl
    with DiagnosticableTreeMixin
    implements _WorkoutRecord {
  const _$WorkoutRecordImpl({
    this.id,
    required this.exerciseName,
    required final List<WorkoutSet> sets,
    required this.date,
    this.note,
    this.isDeleted = false,
    this.imagePath,
    this.videoPath,
    this.createdAt,
    this.updatedAt,
  }) : _sets = sets;

  factory _$WorkoutRecordImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorkoutRecordImplFromJson(json);

  @override
  final String? id;
  @override
  final String exerciseName;
  final List<WorkoutSet> _sets;
  @override
  List<WorkoutSet> get sets {
    if (_sets is EqualUnmodifiableListView) return _sets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sets);
  }

  @override
  final DateTime date;
  @override
  final String? note;
  @override
  @JsonKey()
  final bool isDeleted;
  @override
  final String? imagePath;
  // 로컬 파일 경로 또는 서버 URL
  @override
  final String? videoPath;
  // 로컬 파일 경로 또는 서버 URL
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'WorkoutRecord(id: $id, exerciseName: $exerciseName, sets: $sets, date: $date, note: $note, isDeleted: $isDeleted, imagePath: $imagePath, videoPath: $videoPath, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'WorkoutRecord'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('exerciseName', exerciseName))
      ..add(DiagnosticsProperty('sets', sets))
      ..add(DiagnosticsProperty('date', date))
      ..add(DiagnosticsProperty('note', note))
      ..add(DiagnosticsProperty('isDeleted', isDeleted))
      ..add(DiagnosticsProperty('imagePath', imagePath))
      ..add(DiagnosticsProperty('videoPath', videoPath))
      ..add(DiagnosticsProperty('createdAt', createdAt))
      ..add(DiagnosticsProperty('updatedAt', updatedAt));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkoutRecordImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.exerciseName, exerciseName) ||
                other.exerciseName == exerciseName) &&
            const DeepCollectionEquality().equals(other._sets, _sets) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.isDeleted, isDeleted) ||
                other.isDeleted == isDeleted) &&
            (identical(other.imagePath, imagePath) ||
                other.imagePath == imagePath) &&
            (identical(other.videoPath, videoPath) ||
                other.videoPath == videoPath) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    exerciseName,
    const DeepCollectionEquality().hash(_sets),
    date,
    note,
    isDeleted,
    imagePath,
    videoPath,
    createdAt,
    updatedAt,
  );

  /// Create a copy of WorkoutRecord
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkoutRecordImplCopyWith<_$WorkoutRecordImpl> get copyWith =>
      __$$WorkoutRecordImplCopyWithImpl<_$WorkoutRecordImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WorkoutRecordImplToJson(this);
  }
}

abstract class _WorkoutRecord implements WorkoutRecord {
  const factory _WorkoutRecord({
    final String? id,
    required final String exerciseName,
    required final List<WorkoutSet> sets,
    required final DateTime date,
    final String? note,
    final bool isDeleted,
    final String? imagePath,
    final String? videoPath,
    final DateTime? createdAt,
    final DateTime? updatedAt,
  }) = _$WorkoutRecordImpl;

  factory _WorkoutRecord.fromJson(Map<String, dynamic> json) =
      _$WorkoutRecordImpl.fromJson;

  @override
  String? get id;
  @override
  String get exerciseName;
  @override
  List<WorkoutSet> get sets;
  @override
  DateTime get date;
  @override
  String? get note;
  @override
  bool get isDeleted;
  @override
  String? get imagePath; // 로컬 파일 경로 또는 서버 URL
  @override
  String? get videoPath; // 로컬 파일 경로 또는 서버 URL
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of WorkoutRecord
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorkoutRecordImplCopyWith<_$WorkoutRecordImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WorkoutSet _$WorkoutSetFromJson(Map<String, dynamic> json) {
  return _WorkoutSet.fromJson(json);
}

/// @nodoc
mixin _$WorkoutSet {
  double get weight => throw _privateConstructorUsedError;
  int get reps => throw _privateConstructorUsedError;
  double? get calculatedOneRm => throw _privateConstructorUsedError;
  double? get manualOneRm => throw _privateConstructorUsedError;

  /// Serializes this WorkoutSet to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WorkoutSet
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorkoutSetCopyWith<WorkoutSet> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkoutSetCopyWith<$Res> {
  factory $WorkoutSetCopyWith(
    WorkoutSet value,
    $Res Function(WorkoutSet) then,
  ) = _$WorkoutSetCopyWithImpl<$Res, WorkoutSet>;
  @useResult
  $Res call({
    double weight,
    int reps,
    double? calculatedOneRm,
    double? manualOneRm,
  });
}

/// @nodoc
class _$WorkoutSetCopyWithImpl<$Res, $Val extends WorkoutSet>
    implements $WorkoutSetCopyWith<$Res> {
  _$WorkoutSetCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkoutSet
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? weight = null,
    Object? reps = null,
    Object? calculatedOneRm = freezed,
    Object? manualOneRm = freezed,
  }) {
    return _then(
      _value.copyWith(
            weight: null == weight
                ? _value.weight
                : weight // ignore: cast_nullable_to_non_nullable
                      as double,
            reps: null == reps
                ? _value.reps
                : reps // ignore: cast_nullable_to_non_nullable
                      as int,
            calculatedOneRm: freezed == calculatedOneRm
                ? _value.calculatedOneRm
                : calculatedOneRm // ignore: cast_nullable_to_non_nullable
                      as double?,
            manualOneRm: freezed == manualOneRm
                ? _value.manualOneRm
                : manualOneRm // ignore: cast_nullable_to_non_nullable
                      as double?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WorkoutSetImplCopyWith<$Res>
    implements $WorkoutSetCopyWith<$Res> {
  factory _$$WorkoutSetImplCopyWith(
    _$WorkoutSetImpl value,
    $Res Function(_$WorkoutSetImpl) then,
  ) = __$$WorkoutSetImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    double weight,
    int reps,
    double? calculatedOneRm,
    double? manualOneRm,
  });
}

/// @nodoc
class __$$WorkoutSetImplCopyWithImpl<$Res>
    extends _$WorkoutSetCopyWithImpl<$Res, _$WorkoutSetImpl>
    implements _$$WorkoutSetImplCopyWith<$Res> {
  __$$WorkoutSetImplCopyWithImpl(
    _$WorkoutSetImpl _value,
    $Res Function(_$WorkoutSetImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WorkoutSet
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? weight = null,
    Object? reps = null,
    Object? calculatedOneRm = freezed,
    Object? manualOneRm = freezed,
  }) {
    return _then(
      _$WorkoutSetImpl(
        weight: null == weight
            ? _value.weight
            : weight // ignore: cast_nullable_to_non_nullable
                  as double,
        reps: null == reps
            ? _value.reps
            : reps // ignore: cast_nullable_to_non_nullable
                  as int,
        calculatedOneRm: freezed == calculatedOneRm
            ? _value.calculatedOneRm
            : calculatedOneRm // ignore: cast_nullable_to_non_nullable
                  as double?,
        manualOneRm: freezed == manualOneRm
            ? _value.manualOneRm
            : manualOneRm // ignore: cast_nullable_to_non_nullable
                  as double?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WorkoutSetImpl implements _WorkoutSet {
  const _$WorkoutSetImpl({
    required this.weight,
    required this.reps,
    this.calculatedOneRm,
    this.manualOneRm,
  });

  factory _$WorkoutSetImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorkoutSetImplFromJson(json);

  @override
  final double weight;
  @override
  final int reps;
  @override
  final double? calculatedOneRm;
  @override
  final double? manualOneRm;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkoutSetImpl &&
            (identical(other.weight, weight) || other.weight == weight) &&
            (identical(other.reps, reps) || other.reps == reps) &&
            (identical(other.calculatedOneRm, calculatedOneRm) ||
                other.calculatedOneRm == calculatedOneRm) &&
            (identical(other.manualOneRm, manualOneRm) ||
                other.manualOneRm == manualOneRm));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, weight, reps, calculatedOneRm, manualOneRm);

  /// Create a copy of WorkoutSet
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkoutSetImplCopyWith<_$WorkoutSetImpl> get copyWith =>
      __$$WorkoutSetImplCopyWithImpl<_$WorkoutSetImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WorkoutSetImplToJson(this);
  }
}

abstract class _WorkoutSet implements WorkoutSet {
  const factory _WorkoutSet({
    required final double weight,
    required final int reps,
    final double? calculatedOneRm,
    final double? manualOneRm,
  }) = _$WorkoutSetImpl;

  factory _WorkoutSet.fromJson(Map<String, dynamic> json) =
      _$WorkoutSetImpl.fromJson;

  @override
  double get weight;
  @override
  int get reps;
  @override
  double? get calculatedOneRm;
  @override
  double? get manualOneRm;

  /// Create a copy of WorkoutSet
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorkoutSetImplCopyWith<_$WorkoutSetImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workout_record.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WorkoutRecordImpl _$$WorkoutRecordImplFromJson(Map<String, dynamic> json) =>
    _$WorkoutRecordImpl(
      id: json['id'] as String?,
      exerciseName: json['exerciseName'] as String,
      sets: (json['sets'] as List<dynamic>)
          .map((e) => WorkoutSet.fromJson(e as Map<String, dynamic>))
          .toList(),
      date: DateTime.parse(json['date'] as String),
      note: json['note'] as String?,
      isDeleted: json['isDeleted'] as bool? ?? false,
      imagePath: json['imagePath'] as String?,
      videoPath: json['videoPath'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$WorkoutRecordImplToJson(_$WorkoutRecordImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'exerciseName': instance.exerciseName,
      'sets': instance.sets,
      'date': instance.date.toIso8601String(),
      'note': instance.note,
      'isDeleted': instance.isDeleted,
      'imagePath': instance.imagePath,
      'videoPath': instance.videoPath,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

_$WorkoutSetImpl _$$WorkoutSetImplFromJson(Map<String, dynamic> json) =>
    _$WorkoutSetImpl(
      weight: (json['weight'] as num).toDouble(),
      reps: (json['reps'] as num).toInt(),
      calculatedOneRm: (json['calculatedOneRm'] as num?)?.toDouble(),
      manualOneRm: (json['manualOneRm'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$$WorkoutSetImplToJson(_$WorkoutSetImpl instance) =>
    <String, dynamic>{
      'weight': instance.weight,
      'reps': instance.reps,
      'calculatedOneRm': instance.calculatedOneRm,
      'manualOneRm': instance.manualOneRm,
    };

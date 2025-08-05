// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'social_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserImpl _$$UserImplFromJson(Map<String, dynamic> json) => _$UserImpl(
  id: json['id'] as String,
  username: json['username'] as String,
  displayName: json['displayName'] as String,
  profileImageUrl: json['profileImageUrl'] as String?,
  bio: json['bio'] as String?,
  followersCount: (json['followersCount'] as num?)?.toInt() ?? 0,
  followingCount: (json['followingCount'] as num?)?.toInt() ?? 0,
  isFollowing: json['isFollowing'] as bool? ?? false,
  isCurrentUser: json['isCurrentUser'] as bool? ?? false,
  isDeleted: json['isDeleted'] as bool? ?? false,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$$UserImplToJson(_$UserImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
      'displayName': instance.displayName,
      'profileImageUrl': instance.profileImageUrl,
      'bio': instance.bio,
      'followersCount': instance.followersCount,
      'followingCount': instance.followingCount,
      'isFollowing': instance.isFollowing,
      'isCurrentUser': instance.isCurrentUser,
      'isDeleted': instance.isDeleted,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

_$PostImpl _$$PostImplFromJson(Map<String, dynamic> json) => _$PostImpl(
  id: json['id'] as String,
  userId: json['userId'] as String,
  username: json['username'] as String,
  content: json['content'] as String,
  imageUrl: json['imageUrl'] as String?,
  videoUrl: json['videoUrl'] as String?,
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  likesCount: (json['likesCount'] as num?)?.toInt() ?? 0,
  commentsCount: (json['commentsCount'] as num?)?.toInt() ?? 0,
  isLiked: json['isLiked'] as bool? ?? false,
  postType:
      $enumDecodeNullable(_$PostTypeEnumMap, json['postType']) ??
      PostType.general,
  hasVoting: json['hasVoting'] as bool? ?? false,
  repVotes: (json['repVotes'] as num?)?.toInt() ?? 0,
  noRepVotes: (json['noRepVotes'] as num?)?.toInt() ?? 0,
  userVote: $enumDecodeNullable(_$VoteTypeEnumMap, json['userVote']),
  exerciseName: json['exerciseName'] as String?,
  weight: (json['weight'] as num?)?.toDouble(),
  reps: (json['reps'] as num?)?.toInt(),
  isDeleted: json['isDeleted'] as bool? ?? false,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$$PostImplToJson(_$PostImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'username': instance.username,
      'content': instance.content,
      'imageUrl': instance.imageUrl,
      'videoUrl': instance.videoUrl,
      'tags': instance.tags,
      'likesCount': instance.likesCount,
      'commentsCount': instance.commentsCount,
      'isLiked': instance.isLiked,
      'postType': _$PostTypeEnumMap[instance.postType]!,
      'hasVoting': instance.hasVoting,
      'repVotes': instance.repVotes,
      'noRepVotes': instance.noRepVotes,
      'userVote': _$VoteTypeEnumMap[instance.userVote],
      'exerciseName': instance.exerciseName,
      'weight': instance.weight,
      'reps': instance.reps,
      'isDeleted': instance.isDeleted,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

const _$PostTypeEnumMap = {
  PostType.general: 'general',
  PostType.workout: 'workout',
  PostType.formCheck: 'formCheck',
};

const _$VoteTypeEnumMap = {VoteType.rep: 'rep', VoteType.norep: 'norep'};

_$CommentImpl _$$CommentImplFromJson(Map<String, dynamic> json) =>
    _$CommentImpl(
      id: json['id'] as String,
      postId: json['postId'] as String,
      userId: json['userId'] as String,
      username: json['username'] as String,
      userProfileImageUrl: json['userProfileImageUrl'] as String?,
      content: json['content'] as String,
      likesCount: (json['likesCount'] as num?)?.toInt() ?? 0,
      isLiked: json['isLiked'] as bool? ?? false,
      isDeleted: json['isDeleted'] as bool? ?? false,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$CommentImplToJson(_$CommentImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'postId': instance.postId,
      'userId': instance.userId,
      'username': instance.username,
      'userProfileImageUrl': instance.userProfileImageUrl,
      'content': instance.content,
      'likesCount': instance.likesCount,
      'isLiked': instance.isLiked,
      'isDeleted': instance.isDeleted,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

_$NotificationImpl _$$NotificationImplFromJson(Map<String, dynamic> json) =>
    _$NotificationImpl(
      id: json['id'] as String,
      userId: json['userId'] as String,
      triggerUserId: json['triggerUserId'] as String,
      triggerUsername: json['triggerUsername'] as String,
      triggerUserProfileImageUrl: json['triggerUserProfileImageUrl'] as String?,
      type: $enumDecode(_$NotificationTypeEnumMap, json['type']),
      postId: json['postId'] as String?,
      commentId: json['commentId'] as String?,
      content: json['content'] as String?,
      isRead: json['isRead'] as bool? ?? false,
      isDeleted: json['isDeleted'] as bool? ?? false,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$NotificationImplToJson(_$NotificationImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'triggerUserId': instance.triggerUserId,
      'triggerUsername': instance.triggerUsername,
      'triggerUserProfileImageUrl': instance.triggerUserProfileImageUrl,
      'type': _$NotificationTypeEnumMap[instance.type]!,
      'postId': instance.postId,
      'commentId': instance.commentId,
      'content': instance.content,
      'isRead': instance.isRead,
      'isDeleted': instance.isDeleted,
      'createdAt': instance.createdAt.toIso8601String(),
    };

const _$NotificationTypeEnumMap = {
  NotificationType.follow: 'follow',
  NotificationType.like: 'like',
  NotificationType.comment: 'comment',
  NotificationType.mention: 'mention',
  NotificationType.vote: 'vote',
};

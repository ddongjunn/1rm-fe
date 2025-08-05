import 'package:freezed_annotation/freezed_annotation.dart';

part 'social_models.freezed.dart';
part 'social_models.g.dart';

@freezed
class User with _$User {
  const factory User({
    required String id,
    required String username,
    required String displayName,
    String? profileImageUrl,
    String? bio,
    @Default(0) int followersCount,
    @Default(0) int followingCount,
    @Default(false) bool isFollowing,
    @Default(false) bool isCurrentUser,
    @Default(false) bool isDeleted,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}

@freezed
class Post with _$Post {
  const factory Post({
    required String id,
    required String userId,
    required String username,
    required String content,
    String? imageUrl,
    String? videoUrl,
    @Default([]) List<String> tags,
    @Default(0) int likesCount,
    @Default(0) int commentsCount,
    @Default(false) bool isLiked,
    // 게시물 타입
    @Default(PostType.general) PostType postType,
    // 투표 기능 추가
    @Default(false) bool hasVoting,
    @Default(0) int repVotes,    // 랩(좋은 폼) 투표
    @Default(0) int noRepVotes,  // 노랩(나쁜 폼) 투표
    VoteType? userVote,          // 사용자의 투표 상태
    // 운동 관련 정보
    String? exerciseName,
    double? weight,
    int? reps,
    @Default(false) bool isDeleted,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _Post;

  factory Post.fromJson(Map<String, dynamic> json) => _$PostFromJson(json);
}

@freezed
class Comment with _$Comment {
  const factory Comment({
    required String id,
    required String postId,
    required String userId,
    required String username,
    String? userProfileImageUrl,
    required String content,
    @Default(0) int likesCount,
    @Default(false) bool isLiked,
    @Default(false) bool isDeleted,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _Comment;

  factory Comment.fromJson(Map<String, dynamic> json) => _$CommentFromJson(json);
}

@freezed
class Notification with _$Notification {
  const factory Notification({
    required String id,
    required String userId,
    required String triggerUserId,
    required String triggerUsername,
    String? triggerUserProfileImageUrl,
    required NotificationType type,
    String? postId,
    String? commentId,
    String? content,
    @Default(false) bool isRead,
    @Default(false) bool isDeleted,
    required DateTime createdAt,
  }) = _Notification;

  factory Notification.fromJson(Map<String, dynamic> json) => _$NotificationFromJson(json);
}

enum NotificationType {
  follow,
  like,
  comment,
  mention,
  vote,  // 투표 알림 추가
}

enum PostType {
  general,    // 일반 게시물
  workout,    // 운동 기록 게시물
  formCheck,  // 폼 체크 요청 게시물
}

enum VoteType {
  rep,    // 좋은 폼
  norep,  // 나쁜 폼
}

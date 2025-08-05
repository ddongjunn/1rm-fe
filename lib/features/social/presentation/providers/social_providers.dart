import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/models/social_models.dart';

part 'social_providers.g.dart';

// 테스트 데이터
final _testUsers = [
  User(
    id: 'user1',
    username: 'fitness_lover',
    displayName: '헬스왕',
    profileImageUrl: 'https://randomuser.me/api/portraits/men/32.jpg',
    bio: '매일 운동하는 헬스 마니아입니다. 1RM 갱신이 목표!',
    followersCount: 120,
    followingCount: 45,
  ),
  User(
    id: 'user2',
    username: 'power_lifter',
    displayName: '파워리프터',
    profileImageUrl: 'https://randomuser.me/api/portraits/women/44.jpg',
    bio: '스쿼트, 데드리프트, 벤치프레스 전문',
    followersCount: 350,
    followingCount: 78,
  ),
  User(
    id: 'user3',
    username: 'gym_rat',
    displayName: '운동쥐',
    profileImageUrl: 'https://randomuser.me/api/portraits/men/67.jpg',
    bio: '운동이 곧 삶이다',
    followersCount: 89,
    followingCount: 102,
  ),
];

final _testPosts = [
  Post(
    id: 'post1',
    userId: 'user1',
    username: 'fitness_lover',
    content: '오늘 데드리프트 1RM 갱신! 150kg 달성 🎉',
    tags: ['데드리프트', '1RM', 'PR'],
    likesCount: 45,
    commentsCount: 12,
    createdAt: DateTime.now().subtract(const Duration(hours: 3)),
  ),
  Post(
    id: 'post2',
    userId: 'user2',
    username: 'power_lifter',
    content: '벤치프레스 100kg 5세트 성공! 꾸준히 하면 늘어요 💪',
    imageUrl: 'https://images.unsplash.com/photo-1541534741688-6078c6bfb5c5',
    tags: ['벤치프레스', '가슴운동'],
    likesCount: 78,
    commentsCount: 24,
    createdAt: DateTime.now().subtract(const Duration(days: 1)),
  ),
  Post(
    id: 'post3',
    userId: 'user3',
    username: 'gym_rat',
    content: '오늘의 운동 루틴: 등, 이두 초집중!',
    tags: ['등운동', '이두운동', '헬린이'],
    likesCount: 32,
    commentsCount: 8,
    createdAt: DateTime.now().subtract(const Duration(days: 2)),
  ),
  // 투표 기능이 있는 폼 체크 게시물
  Post(
    id: 'post4',
    userId: 'user1',
    username: 'fitness_lover',
    content: '스쿼트 폼 체크 부탁드려요! 무릎이 발끝을 넘어가는 것 같은데 괜찮을까요?',
    videoUrl: 'https://sample-videos.com/zip/10/mp4/SampleVideo_1280x720_1mb.mp4',
    tags: ['스쿼트', '폼체크', '피드백'],
    postType: PostType.formCheck,
    exerciseName: '스쿼트',
    weight: 80.0,
    reps: 10,
    hasVoting: true,
    repVotes: 15,
    noRepVotes: 3,
    userVote: null, // 현재 사용자는 아직 투표하지 않음
    likesCount: 8,
    commentsCount: 12,
    createdAt: DateTime.now().subtract(const Duration(hours: 5)),
  ),
  Post(
    id: 'post5',
    userId: 'user2',
    username: 'power_lifter',
    content: '데드리프트 180kg 도전! 폼이 어떤지 확인해주세요 💪',
    imageUrl: 'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b',
    tags: ['데드리프트', '폼체크', '1RM'],
    postType: PostType.formCheck,
    exerciseName: '데드리프트',
    weight: 180.0,
    reps: 1,
    hasVoting: true,
    repVotes: 25,
    noRepVotes: 2,
    userVote: VoteType.rep, // 현재 사용자가 이미 '랩' 투표함
    likesCount: 42,
    commentsCount: 18,
    createdAt: DateTime.now().subtract(const Duration(hours: 8)),
  ),
  Post(
    id: 'post6',
    userId: 'user3',
    username: 'gym_rat',
    content: '벤치프레스 90kg 5회, 가슴에 제대로 자극이 오는지 확인 부탁해요!',
    videoUrl: 'https://sample-videos.com/zip/10/mp4/SampleVideo_640x360_1mb.mp4',
    tags: ['벤치프레스', '폼체크', '가슴운동'],
    postType: PostType.formCheck,
    exerciseName: '벤치프레스',
    weight: 90.0,
    reps: 5,
    hasVoting: true,
    repVotes: 8,
    noRepVotes: 12,
    userVote: VoteType.norep, // 현재 사용자가 '노랩' 투표함
    likesCount: 15,
    commentsCount: 9,
    createdAt: DateTime.now().subtract(const Duration(hours: 12)),
  ),
];

final _testComments = [
  Comment(
    id: 'comment1',
    postId: 'post1',
    userId: 'user2',
    username: 'power_lifter',
    userProfileImageUrl: 'https://randomuser.me/api/portraits/women/44.jpg',
    content: '대단해요! 저도 곧 150kg 도전할게요!',
    likesCount: 5,
    createdAt: DateTime.now().subtract(const Duration(hours: 2)),
  ),
  Comment(
    id: 'comment2',
    postId: 'post1',
    userId: 'user3',
    username: 'gym_rat',
    userProfileImageUrl: 'https://randomuser.me/api/portraits/men/67.jpg',
    content: '어떤 프로그램으로 훈련하시나요?',
    likesCount: 2,
    createdAt: DateTime.now().subtract(const Duration(hours: 1)),
  ),
];

final _testNotifications = [
  Notification(
    id: 'notif1',
    userId: 'currentUser',
    triggerUserId: 'user1',
    triggerUsername: 'fitness_lover',
    triggerUserProfileImageUrl: 'https://randomuser.me/api/portraits/men/32.jpg',
    type: NotificationType.follow,
    createdAt: DateTime.now().subtract(const Duration(hours: 2)),
  ),
  Notification(
    id: 'notif2',
    userId: 'currentUser',
    triggerUserId: 'user2',
    triggerUsername: 'power_lifter',
    triggerUserProfileImageUrl: 'https://randomuser.me/api/portraits/women/44.jpg',
    type: NotificationType.like,
    postId: 'userPost1',
    createdAt: DateTime.now().subtract(const Duration(days: 1)),
  ),
  Notification(
    id: 'notif3',
    userId: 'currentUser',
    triggerUserId: 'user3',
    triggerUsername: 'gym_rat',
    triggerUserProfileImageUrl: 'https://randomuser.me/api/portraits/men/67.jpg',
    type: NotificationType.comment,
    postId: 'userPost2',
    commentId: 'comment123',
    content: '정말 멋진 운동이네요!',
    createdAt: DateTime.now().subtract(const Duration(days: 2)),
  ),
];

// 사용자 프로바이더
@riverpod
class Users extends _$Users {
  @override
  Future<List<User>> build() async {
    // 실제로는 API 호출
    await Future.delayed(const Duration(seconds: 1));
    return _testUsers;
  }
  
  // 사용자 검색
  Future<List<User>> searchUsers(String query) async {
    if (query.isEmpty) {
      return _testUsers;
    }
    
    final lowercaseQuery = query.toLowerCase();
    return _testUsers.where((user) {
      return user.username.toLowerCase().contains(lowercaseQuery) ||
          user.displayName.toLowerCase().contains(lowercaseQuery);
    }).toList();
  }
  
  // 팔로우/언팔로우
  Future<void> toggleFollow(String userId) async {
    state = const AsyncLoading();
    
    try {
      // 실제로는 API 호출
      await Future.delayed(const Duration(milliseconds: 500));
      
      final updatedUsers = state.value?.map((user) {
        if (user.id == userId) {
          final isCurrentlyFollowing = user.isFollowing;
          return user.copyWith(
            isFollowing: !isCurrentlyFollowing,
            followersCount: isCurrentlyFollowing 
                ? user.followersCount - 1 
                : user.followersCount + 1,
          );
        }
        return user;
      }).toList() ?? [];
      
      state = AsyncData(updatedUsers);
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }
}

// 피드 프로바이더
@riverpod
class Feed extends _$Feed {
  @override
  Future<List<Post>> build() async {
    // 실제로는 API 호출
    await Future.delayed(const Duration(seconds: 1));
    return _testPosts;
  }
  
  // 게시물 좋아요/좋아요 취소
  Future<void> toggleLike(String postId) async {
    state = const AsyncLoading();
    
    try {
      // 실제로는 API 호출
      await Future.delayed(const Duration(milliseconds: 500));
      
      final updatedPosts = state.value?.map((post) {
        if (post.id == postId) {
          final isCurrentlyLiked = post.isLiked;
          return post.copyWith(
            isLiked: !isCurrentlyLiked,
            likesCount: isCurrentlyLiked 
                ? post.likesCount - 1 
                : post.likesCount + 1,
          );
        }
        return post;
      }).toList() ?? [];
      
      state = AsyncData(updatedPosts);
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }
  
  // 새 게시물 작성
  Future<void> createPost(String content, List<String> tags, String? mediaUrl, {bool hasVoting = false}) async {
    state = const AsyncLoading();
    
    try {
      // 실제로는 API 호출
      await Future.delayed(const Duration(seconds: 1));
      
      final newPost = Post(
        id: 'new_${DateTime.now().millisecondsSinceEpoch}',
        userId: 'currentUser',
        username: 'current_user',
        content: content,
        tags: tags,
        imageUrl: mediaUrl, // 이미지 또는 비디오 URL
        hasVoting: hasVoting, // 폼 체크 투표 활성화 여부
        repVotes: 0, // 초기 투표 수 0
        noRepVotes: 0, // 초기 투표 수 0
        postType: hasVoting ? PostType.formCheck : PostType.general, // 폼 체크 요청이면 formCheck 타입으로 설정
        createdAt: DateTime.now(),
      );
      
      final currentPosts = state.value ?? [];
      state = AsyncData([newPost, ...currentPosts]);
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }
  
  // 투표 기능
  Future<void> vote(String postId, VoteType voteType) async {
    try {
      // 실제로는 API 호출
      await Future.delayed(const Duration(milliseconds: 500));
      
      final updatedPosts = state.value?.map((post) {
        if (post.id == postId) {
          // 기존 투표 취소 처리
          int newRepVotes = post.repVotes;
          int newNoRepVotes = post.noRepVotes;
          
          if (post.userVote == VoteType.rep) {
            newRepVotes--;
          } else if (post.userVote == VoteType.norep) {
            newNoRepVotes--;
          }
          
          // 새 투표 추가
          VoteType? newUserVote;
          if (post.userVote != voteType) {
            newUserVote = voteType;
            if (voteType == VoteType.rep) {
              newRepVotes++;
            } else {
              newNoRepVotes++;
            }
          }
          
          return post.copyWith(
            repVotes: newRepVotes,
            noRepVotes: newNoRepVotes,
            userVote: newUserVote,
          );
        }
        return post;
      }).toList() ?? [];
      
      state = AsyncData(updatedPosts);
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }
}

// 댓글 프로바이더
@riverpod
class Comments extends _$Comments {
  @override
  Future<List<Comment>> build({required String postId}) async {
    // 실제로는 API 호출
    await Future.delayed(const Duration(seconds: 1));
    return _testComments.where((comment) => comment.postId == postId).toList();
  }
  
  // 댓글 작성
  Future<void> addComment(String content) async {
    state = const AsyncLoading();
    
    try {
      // 실제로는 API 호출
      await Future.delayed(const Duration(milliseconds: 800));
      
      final newComment = Comment(
        id: 'new_${DateTime.now().millisecondsSinceEpoch}',
        postId: postId,
        userId: 'currentUser',
        username: 'current_user',
        userProfileImageUrl: 'https://randomuser.me/api/portraits/men/22.jpg',
        content: content,
        createdAt: DateTime.now(),
      );
      
      final currentComments = state.value ?? [];
      state = AsyncData([newComment, ...currentComments]);
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }
  
  // 댓글 좋아요/좋아요 취소
  Future<void> toggleLike(String commentId) async {
    state = const AsyncLoading();
    
    try {
      // 실제로는 API 호출
      await Future.delayed(const Duration(milliseconds: 500));
      
      final updatedComments = state.value?.map((comment) {
        if (comment.id == commentId) {
          final isCurrentlyLiked = comment.isLiked;
          return comment.copyWith(
            isLiked: !isCurrentlyLiked,
            likesCount: isCurrentlyLiked 
                ? comment.likesCount - 1 
                : comment.likesCount + 1,
          );
        }
        return comment;
      }).toList() ?? [];
      
      state = AsyncData(updatedComments);
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }
}

// 알림 프로바이더
@riverpod
class Notifications extends _$Notifications {
  @override
  Future<List<Notification>> build() async {
    // 실제로는 API 호출
    await Future.delayed(const Duration(seconds: 1));
    return _testNotifications;
  }
  
  // 알림 읽음 표시
  Future<void> markAsRead(String notificationId) async {
    state = const AsyncLoading();
    
    try {
      // 실제로는 API 호출
      await Future.delayed(const Duration(milliseconds: 500));
      
      final updatedNotifications = state.value?.map((notification) {
        if (notification.id == notificationId) {
          return notification.copyWith(isRead: true);
        }
        return notification;
      }).toList() ?? [];
      
      state = AsyncData(updatedNotifications);
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }
  
  // 모든 알림 읽음 표시
  Future<void> markAllAsRead() async {
    state = const AsyncLoading();
    
    try {
      // 실제로는 API 호출
      await Future.delayed(const Duration(seconds: 1));
      
      final updatedNotifications = state.value?.map((notification) {
        return notification.copyWith(isRead: true);
      }).toList() ?? [];
      
      state = AsyncData(updatedNotifications);
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }
}

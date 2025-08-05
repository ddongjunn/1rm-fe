import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/presentation/widgets/bottom_navigation.dart';
import '../../../../core/presentation/widgets/app_top_navigation.dart';
import '../../domain/models/social_models.dart';
import '../providers/social_providers.dart';

class PostDetailScreen extends HookConsumerWidget {
  final Post post;

  const PostDetailScreen({
    super.key,
    required this.post,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final commentsAsync = ref.watch(commentsProvider(postId: post.id));
    final textController = TextEditingController();

    return Scaffold(
      appBar: const AppTopNavigation(title: '게시물'),
      bottomNavigationBar: const BottomNavigation(currentIndex: 3),
      body: Column(
        children: [
          // 게시물 내용
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 게시물 헤더 (사용자 정보)
                  ListTile(
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(
                        'https://randomuser.me/api/portraits/men/32.jpg',
                      ),
                    ),
                    title: Text(
                      post.username,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      _formatDate(post.createdAt),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.more_vert),
                      onPressed: () {
                        // 게시물 옵션 메뉴
                      },
                    ),
                  ),

                  // 게시물 내용
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      post.content,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ),

                  // 게시물 이미지 (있는 경우)
                  if (post.imageUrl != null)
                    Container(
                      constraints: const BoxConstraints(
                        maxHeight: 300,
                      ),
                      width: double.infinity,
                      child: Image.network(
                        post.imageUrl!,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Center(
                            child: Icon(
                              Icons.broken_image,
                              size: 50,
                              color: Colors.grey,
                            ),
                          );
                        },
                      ),
                    ),

                  // 태그 목록
                  if (post.tags.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Wrap(
                        spacing: 8,
                        children: post.tags.map((tag) {
                          return Chip(
                            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            label: Text('#$tag'),
                            labelStyle: const TextStyle(fontSize: 12),
                            padding: EdgeInsets.zero,
                            visualDensity: VisualDensity.compact,
                          );
                        }).toList(),
                      ),
                    ),

                  // 좋아요, 댓글 수
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Text(
                          '좋아요 ${post.likesCount}개',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(width: 16),
                        Text(
                          '댓글 ${post.commentsCount}개',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),

                  // 구분선
                  const Divider(height: 1),

                  // 액션 버튼
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      IconButton(
                        tooltip: '좋아요',
                        onPressed: () {
                          ref.read(feedProvider.notifier).toggleLike(post.id);
                        },
                        iconSize: 24,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
                        icon: Icon(
                          post.isLiked ? Icons.favorite : Icons.favorite_border,
                          color: post.isLiked
                              ? Theme.of(context).colorScheme.error
                              : Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                      if (post.hasVoting) ...[
                        IconButton(
                          tooltip: '랩',
                          onPressed: post.userVote == VoteType.rep
                              ? null
                              : () => ref.read(feedProvider.notifier).vote(post.id, VoteType.rep),
                          iconSize: 24,
                          padding: EdgeInsets.zero,
                          constraints:
                              const BoxConstraints(minWidth: 40, minHeight: 40),
                          icon: Icon(
                            Icons.thumb_up,
                            color: post.userVote == VoteType.rep
                                ? Theme.of(context).colorScheme.primary
                                : Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                        ),
                        IconButton(
                          tooltip: '노랩',
                          onPressed: post.userVote == VoteType.norep
                              ? null
                              : () => ref.read(feedProvider.notifier).vote(post.id, VoteType.norep),
                          iconSize: 24,
                          padding: EdgeInsets.zero,
                          constraints:
                              const BoxConstraints(minWidth: 40, minHeight: 40),
                          icon: Icon(
                            Icons.thumb_down,
                            color: post.userVote == VoteType.norep
                                ? Theme.of(context).colorScheme.error
                                : Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                      IconButton(
                        tooltip: '댓글',
                        onPressed: () {
                          // 이미 댓글 섹션에 있음
                          // 스크롤 또는 포커스 로직이 필요하면 여기에 추가
                        },
                        iconSize: 24,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
                        icon: const Icon(Icons.comment_outlined),
                      ),
                      IconButton(
                        tooltip: '공유',
                        onPressed: () {
                          // TODO: 공유 기능 구현
                        },
                        iconSize: 24,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
                        icon: const Icon(Icons.share_outlined),
                      ),
                    ],
                  ),

                  const Divider(height: 1),

                  // 댓글 섹션 헤더
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      '댓글',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),

                  // 댓글 목록
                  commentsAsync.when(
                    data: (comments) {
                      if (comments.isEmpty) {
                        return const Padding(
                          padding: EdgeInsets.all(16),
                          child: Center(
                            child: Text('아직 댓글이 없습니다'),
                          ),
                        );
                      }

                      return ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: comments.length,
                        itemBuilder: (context, index) {
                          final comment = comments[index];
                          return _buildCommentItem(context, ref, comment);
                        },
                      );
                    },
                    loading: () => const Center(
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: CircularProgressIndicator(),
                      ),
                    ),
                    error: (error, stack) => Center(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            const Icon(
                              Icons.error_outline,
                              color: Colors.red,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '댓글을 불러오는 중 오류가 발생했습니다',
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 8),
                            ElevatedButton(
                              onPressed: () => ref.invalidate(
                                commentsProvider(postId: post.id),
                              ),
                              child: const Text('다시 시도'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 댓글 입력 필드
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, -1),
                ),
              ],
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 16,
                  backgroundImage: NetworkImage(
                    'https://randomuser.me/api/portraits/men/22.jpg',
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: textController,
                    decoration: const InputDecoration(
                      hintText: '댓글 작성...',
                      border: InputBorder.none,
                    ),
                    maxLines: null,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: () {
                    final content = textController.text.trim();
                    if (content.isNotEmpty) {
                      ref
                          .read(commentsProvider(postId: post.id).notifier)
                          .addComment(content);
                      textController.clear();
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCommentItem(
    BuildContext context,
    WidgetRef ref,
    Comment comment,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 16,
            backgroundImage: comment.userProfileImageUrl != null
                ? NetworkImage(comment.userProfileImageUrl!)
                : null,
            child: comment.userProfileImageUrl == null
                ? Text(comment.username[0])
                : null,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      comment.username,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _formatDate(comment.createdAt),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(comment.content),
                const SizedBox(height: 4),
                Row(
                  children: [
                    TextButton(
                      onPressed: () {
                        ref
                            .read(commentsProvider(postId: post.id).notifier)
                            .toggleLike(comment.id);
                      },
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: const Size(0, 0),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: Text(
                        '좋아요 ${comment.likesCount}개',
                        style: TextStyle(
                          fontSize: 12,
                          color: comment.isLiked
                              ? Theme.of(context).colorScheme.primary
                              : Colors.grey,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    TextButton(
                      onPressed: () {
                        // 대댓글 기능 (추후 구현)
                      },
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: const Size(0, 0),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: const Text(
                        '답글 달기',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 날짜 포맷팅
  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays > 7) {
      return DateFormat('yyyy년 MM월 dd일').format(date);
    } else if (difference.inDays > 0) {
      return '${difference.inDays}일 전';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}시간 전';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}분 전';
    } else {
      return '방금 전';
    }
  }
}

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../domain/models/social_models.dart' as social;

class PostCard extends StatelessWidget {
  final social.Post post;
  final VoidCallback onLike;
  final VoidCallback onComment;
  final Function(social.VoteType)? onVote;

  const PostCard({
    super.key,
    required this.post,
    required this.onLike,
    required this.onComment,
    this.onVote,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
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

          // 운동 정보 (있는 경우)
          if (post.exerciseName != null || post.weight != null || post.reps != null)
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue[200]!),
              ),
              child: Row(
                children: [
                  Icon(Icons.fitness_center, color: Colors.blue[700], size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '${post.exerciseName ?? '운동'} '
                      '${post.weight != null ? '${post.weight}kg ' : ''}'
                      '${post.reps != null ? '${post.reps}회' : ''}',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: Colors.blue[700],
                      ),
                    ),
                  ),
                ],
              ),
            ),

          // 게시물 내용
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              post.content,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),

          // 미디어 콘텐츠 (이미지 또는 비디오)
          if (post.imageUrl != null || post.videoUrl != null)
            Container(
              constraints: const BoxConstraints(
                maxHeight: 300,
              ),
              width: double.infinity,
              child: post.videoUrl != null
                  ? _buildVideoPlayer(post.videoUrl!)
                  : Image.network(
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
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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

          // 투표 결과 (폼 체크 게시물인 경우)
          if (post.hasVoting)
            Builder(builder: (context) {
              final isDarkMode = Theme.of(context).brightness == Brightness.dark;
              final containerColor = isDarkMode ? Colors.grey[850] : Colors.grey[50];
              final borderColor = isDarkMode ? Colors.grey[700]! : Colors.grey[300]!;
              final titleColor = isDarkMode ? Colors.white : Colors.black87;
              
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: containerColor,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: borderColor),
                  boxShadow: [
                    BoxShadow(
                      color: isDarkMode ? Colors.black26 : Colors.black12,
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.how_to_vote_rounded,
                          size: 20,
                          color: isDarkMode ? Colors.blue[300] : Colors.blue[700],
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '폼 평가 결과',
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: titleColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _buildVoteBar(
                            context,
                            '💪 랩 (좋은 폼)',
                            post.repVotes,
                            post.repVotes + post.noRepVotes,
                            isDarkMode ? Colors.green[400]! : Colors.green,
                            post.userVote == 'rep',
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildVoteBar(
                            context,
                            '❌ 노랩 (개선 필요)',
                            post.noRepVotes,
                            post.repVotes + post.noRepVotes,
                            isDarkMode ? Colors.red[400]! : Colors.red,
                            post.userVote == 'norep',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            }),

          // 좋아요, 댓글 수
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
                if (post.hasVoting) ...[
                  const SizedBox(width: 16),
                  Text(
                    '투표 ${post.repVotes + post.noRepVotes}개',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ],
            ),
          ),

          // 구분선
          const Divider(height: 1),

          // 액션 버튼
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextButton.icon(
                onPressed: onLike,
                icon: Icon(
                  post.isLiked ? Icons.favorite : Icons.favorite_border,
                  color: post.isLiked ? Colors.red : null,
                ),
                label: const Text('좋아요'),
              ),
              TextButton.icon(
                onPressed: onComment,
                icon: const Icon(Icons.comment_outlined),
                label: const Text('댓글'),
              ),
              if (post.hasVoting && onVote != null) ...[
                IconButton(
                  tooltip: '랩',
                  onPressed: post.userVote == social.VoteType.rep
                      ? null
                      : () => onVote!(social.VoteType.rep),
                  iconSize: 24,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
                  icon: Icon(
                    Icons.thumb_up,
                    color: post.userVote == social.VoteType.rep
                        ? Theme.of(context).colorScheme.primary
                        : Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                IconButton(
                  tooltip: '노랩',
                  onPressed: post.userVote == social.VoteType.norep
                      ? null
                      : () => onVote!(social.VoteType.norep),
                  iconSize: 24,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
                  icon: Icon(
                    Icons.thumb_down,
                    color: post.userVote == social.VoteType.norep
                        ? Theme.of(context).colorScheme.error
                        : Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
              if (!post.hasVoting || onVote == null)
                TextButton.icon(
                  onPressed: () {
                    // 공유 기능
                  },
                  icon: const Icon(Icons.share_outlined),
                  label: const Text('공유'),
                ),
            ],
          ),
        ],
      ),
    );
  }

  // 비디오 플레이어 위젯
  Widget _buildVideoPlayer(String videoUrl) {
    return Container(
      color: Colors.black,
      child: Stack(
        alignment: Alignment.center,
        children: [
          const Icon(
            Icons.play_circle_outline,
            size: 64,
            color: Colors.white,
          ),
          Positioned(
            bottom: 8,
            right: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text(
                '비디오',
                style: TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 투표 바 위젯
  Widget _buildVoteBar(
    BuildContext context,
    String label,
    int votes,
    int totalVotes,
    Color color,
    bool isSelected,
  ) {
    final percentage = totalVotes > 0 ? (votes / totalVotes) : 0.0;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    // 다크모드에 맞는 색상 조정
    final backgroundColor = isDarkMode ? Colors.grey[800] : Colors.grey[300];
    final textColor = isDarkMode ? Colors.grey[300] : Colors.grey[700];
    final percentTextColor = isDarkMode ? Colors.grey[400] : Colors.grey[600];
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: isSelected ? color : textColor,
                ),
              ),
            ),
            Text(
              '$votes',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Container(
          height: 8,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(4),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: percentage,
            child: Container(
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '${(percentage * 100).toStringAsFixed(1)}%',
          style: TextStyle(fontSize: 11, color: percentTextColor, fontWeight: FontWeight.w500),
        ),
      ],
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

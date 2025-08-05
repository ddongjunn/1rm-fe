import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';

import '../../domain/models/social_models.dart' as social;
import '../providers/social_providers.dart';

class NotificationsScreen extends HookConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notificationsAsync = ref.watch(notificationsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('알림'),
        actions: [
          // 모든 알림 읽음 표시 버튼
          IconButton(
            icon: const Icon(Icons.done_all),
            onPressed: () {
              ref.read(notificationsProvider.notifier).markAllAsRead();
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(notificationsProvider);
        },
        child: notificationsAsync.when(
          data: (notifications) {
            if (notifications.isEmpty) {
              return const Center(
                child: Text('알림이 없습니다'),
              );
            }

            return ListView.builder(
              itemCount: notifications.length,
              itemBuilder: (context, index) {
                final notification = notifications[index];
                return _buildNotificationItem(context, ref, notification);
              },
            );
          },
          loading: () => const Center(
            child: CircularProgressIndicator(),
          ),
          error: (error, stack) => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.error_outline,
                  color: Colors.red,
                  size: 48,
                ),
                const SizedBox(height: 16),
                Text(
                  '오류가 발생했습니다',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  error.toString(),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () => ref.invalidate(notificationsProvider),
                  child: const Text('다시 시도'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationItem(
    BuildContext context,
    WidgetRef ref,
    social.Notification notification,
  ) {
    final backgroundColor = notification.isRead
        ? Colors.transparent
        : Theme.of(context).colorScheme.primary.withOpacity(0.1);

    return InkWell(
      onTap: () {
        // 알림 읽음 표시
        ref.read(notificationsProvider.notifier).markAsRead(notification.id);

        // 알림 유형에 따라 다른 화면으로 이동
        _navigateByNotificationType(context, notification);
      },
      child: Container(
        color: backgroundColor,
        child: ListTile(
          leading: CircleAvatar(
            backgroundImage: notification.triggerUserProfileImageUrl != null
                ? NetworkImage(notification.triggerUserProfileImageUrl!)
                : null,
            child: notification.triggerUserProfileImageUrl == null
                ? Text(notification.triggerUsername[0])
                : null,
          ),
          title: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: notification.triggerUsername,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                TextSpan(
                  text: _getNotificationText(notification),
                ),
              ],
            ),
          ),
          subtitle: Text(
            _formatDate(notification.createdAt),
            style: Theme.of(context).textTheme.bodySmall,
          ),
          trailing: notification.isRead
              ? null
              : Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    shape: BoxShape.circle,
                  ),
                ),
        ),
      ),
    );
  }

  // 알림 유형에 따른 텍스트 반환
  String _getNotificationText(social.Notification notification) {
    switch (notification.type) {
      case social.NotificationType.follow:
        return '님이 회원님을 팔로우하기 시작했습니다';
      case social.NotificationType.like:
        return '님이 회원님의 게시물을 좋아합니다';
      case social.NotificationType.comment:
        return '님이 회원님의 게시물에 댓글을 남겼습니다: "${notification.content ?? ''}"';
      case social.NotificationType.mention:
        return '님이 게시물에서 회원님을 언급했습니다';
      case social.NotificationType.vote:
        return '님이 회원님의 운동 폼에 투표했습니다';
    }
  }

  // 알림 유형에 따른 화면 이동
  void _navigateByNotificationType(
    BuildContext context,
    social.Notification notification,
  ) {
    switch (notification.type) {
      case social.NotificationType.follow:
        Navigator.pushNamed(
          context,
          '/user-profile',
          arguments: notification.triggerUserId,
        );
        break;
      case social.NotificationType.like:
      case social.NotificationType.comment:
      case social.NotificationType.mention:
      case social.NotificationType.vote:
        if (notification.postId != null) {
          Navigator.pushNamed(
            context,
            '/post-detail',
            arguments: notification.postId,
          );
        }
        break;
    }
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

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../social/domain/models/social_models.dart';
import '../../../social/presentation/providers/social_providers.dart';
import '../../../social/presentation/widgets/post_card.dart';

class UserProfileScreen extends HookConsumerWidget {
  final String userId;

  const UserProfileScreen({
    super.key,
    required this.userId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final usersAsync = ref.watch(usersProvider);
    final feedAsync = ref.watch(feedProvider);

    return Scaffold(
      body: usersAsync.when(
        data: (users) {
          final user = users.firstWhere(
            (u) => u.id == userId,
            orElse: () => const User(
              id: '',
              username: '사용자를 찾을 수 없음',
              displayName: '사용자를 찾을 수 없음',
            ),
          );

          if (user.id.isEmpty) {
            return const Center(
              child: Text('사용자를 찾을 수 없습니다'),
            );
          }

          return NestedScrollView(
            headerSliverBuilder: (context, innerBoxIsScrolled) {
              return [
                SliverAppBar(
                  expandedHeight: 200,
                  pinned: true,
                  flexibleSpace: FlexibleSpaceBar(
                    background: _buildProfileHeader(context, ref, user),
                  ),
                ),
                SliverPersistentHeader(
                  delegate: _ProfileTabsDelegate(),
                  pinned: true,
                ),
              ];
            },
            body: TabBarView(
              children: [
                // 게시물 탭
                feedAsync.when(
                  data: (posts) {
                    final userPosts = posts
                        .where((post) => post.userId == userId)
                        .toList();

                    if (userPosts.isEmpty) {
                      return const Center(
                        child: Text('게시물이 없습니다'),
                      );
                    }

                    return ListView.builder(
                      padding: EdgeInsets.zero,
                      itemCount: userPosts.length,
                      itemBuilder: (context, index) {
                        final post = userPosts[index];
                        return PostCard(
                          post: post,
                          onLike: () {
                            ref.read(feedProvider.notifier).toggleLike(post.id);
                          },
                          onComment: () {
                            Navigator.pushNamed(
                              context,
                              '/post-detail',
                              arguments: post,
                            );
                          },
                        );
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
                          onPressed: () => ref.invalidate(feedProvider),
                          child: const Text('다시 시도'),
                        ),
                      ],
                    ),
                  ),
                ),

                // 운동 기록 탭 (추후 구현)
                const Center(
                  child: Text('운동 기록'),
                ),

                // 정보 탭 (추후 구현)
                const Center(
                  child: Text('사용자 정보'),
                ),
              ],
            ),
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
                onPressed: () => ref.invalidate(usersProvider),
                child: const Text('다시 시도'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeader(
    BuildContext context,
    WidgetRef ref,
    User user,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Theme.of(context).colorScheme.primary.withOpacity(0.7),
            Theme.of(context).colorScheme.primary.withOpacity(0.3),
          ],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // 프로필 이미지
              CircleAvatar(
                radius: 40,
                backgroundImage: user.profileImageUrl != null
                    ? NetworkImage(user.profileImageUrl!)
                    : null,
                child: user.profileImageUrl == null
                    ? Text(
                        user.displayName[0],
                        style: const TextStyle(fontSize: 30),
                      )
                    : null,
              ),
              const SizedBox(width: 16),
              // 사용자 정보
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user.displayName,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      '@${user.username}',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white.withOpacity(0.8),
                      ),
                    ),
                  ],
                ),
              ),
              // 팔로우 버튼
              if (!user.isCurrentUser)
                ElevatedButton(
                  onPressed: () {
                    ref.read(usersProvider.notifier).toggleFollow(user.id);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: user.isFollowing
                        ? Colors.grey
                        : Theme.of(context).colorScheme.secondary,
                    foregroundColor: Colors.white,
                  ),
                  child: Text(user.isFollowing ? '팔로잉' : '팔로우'),
                ),
            ],
          ),
          const SizedBox(height: 16),
          // 자기소개
          if (user.bio != null && user.bio!.isNotEmpty)
            Text(
              user.bio!,
              style: const TextStyle(
                color: Colors.white,
              ),
            ),
          const SizedBox(height: 16),
          // 팔로워/팔로잉 수
          Row(
            children: [
              _buildStatItem('게시물', '0'),
              const SizedBox(width: 24),
              _buildStatItem('팔로워', user.followersCount.toString()),
              const SizedBox(width: 24),
              _buildStatItem('팔로잉', user.followingCount.toString()),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.8),
          ),
        ),
      ],
    );
  }
}

class _ProfileTabsDelegate extends SliverPersistentHeaderDelegate {
  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: const TabBar(
        tabs: [
          Tab(icon: Icon(Icons.grid_on), text: '게시물'),
          Tab(icon: Icon(Icons.fitness_center), text: '운동'),
          Tab(icon: Icon(Icons.info_outline), text: '정보'),
        ],
      ),
    );
  }

  @override
  double get maxExtent => 72;

  @override
  double get minExtent => 72;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return false;
  }
}

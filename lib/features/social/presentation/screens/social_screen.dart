import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/presentation/widgets/bottom_navigation.dart';
import '../../../../core/presentation/widgets/app_top_navigation.dart';
import '../providers/social_providers.dart';
import '../widgets/post_card.dart';
import '../widgets/user_search_delegate.dart';
import 'create_post_screen.dart';

class SocialScreen extends HookConsumerWidget {
  const SocialScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final feedAsync = ref.watch(feedProvider);
    
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppTopNavigation(
          title: '소셜',
          actions: [
            // 검색 버튼
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: () {
                showSearch(
                  context: context,
                  delegate: UserSearchDelegate(ref),
                );
              },
            ),
          ],
        ),
        body: Column(
          children: [
            TabBar(
              tabs: const [
                Tab(text: '피드'),
                Tab(text: '인기'),
                Tab(text: '팔로잉'),
              ],
              indicatorColor: Theme.of(context).colorScheme.primary,
              labelColor: Theme.of(context).colorScheme.primary,
              unselectedLabelColor: Colors.grey,
            ),
            Expanded(
              child: TabBarView(
                children: [
                  // 피드 탭
                  feedAsync.when(
                    data: (posts) {
                      if (posts.isEmpty) {
                        return const Center(
                          child: Text('피드가 비어있습니다. 사람들을 팔로우하거나 글을 작성해보세요!'),
                        );
                      }
                      return ListView.builder(
                        padding: const EdgeInsets.only(top: 8),
                        itemCount: posts.length,
                        itemBuilder: (context, index) {
                          final post = posts[index];
                          return PostCard(
                            post: post,
                            onLike: () {
                              // 좋아요 기능 구현
                              ref.read(feedProvider.notifier).toggleLike(post.id);
                            },
                            onComment: () {
                              // 댓글 화면으로 이동
                              context.push('/social/post/${post.id}');
                            },
                          );
                        },
                      );
                    },
                    loading: () => const Center(child: CircularProgressIndicator()),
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
                  
                  // 인기 탭
                  const Center(
                    child: Text('인기 게시물'),
                  ),
                  
                  // 팔로잉 탭
                  const Center(
                    child: Text('팔로잉 게시물'),
                  ),
                ],
              ),
            ),
          ],
        ),
        bottomNavigationBar: const BottomNavigation(currentIndex: 3),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const CreatePostScreen(),
              ),
            );
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}

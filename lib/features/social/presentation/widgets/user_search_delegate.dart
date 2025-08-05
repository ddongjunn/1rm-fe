import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../domain/models/social_models.dart';
import '../providers/social_providers.dart';

class UserSearchDelegate extends SearchDelegate<User?> {
  final WidgetRef ref;

  UserSearchDelegate(this.ref);

  @override
  String get searchFieldLabel => '사용자 검색';

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          icon: const Icon(Icons.clear),
          onPressed: () {
            query = '';
            showSuggestions(context);
          },
        ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, null);
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return _buildSearchResults();
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return _buildSearchResults();
  }

  Widget _buildSearchResults() {
    return FutureBuilder<List<User>>(
      future: ref.read(usersProvider.notifier).searchUsers(query),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (snapshot.hasError) {
          return Center(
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
                  snapshot.error.toString(),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        }

        final users = snapshot.data ?? [];

        if (users.isEmpty) {
          return const Center(
            child: Text('검색 결과가 없습니다'),
          );
        }

        return ListView.builder(
          itemCount: users.length,
          itemBuilder: (context, index) {
            final user = users[index];
            return ListTile(
              leading: CircleAvatar(
                backgroundImage: user.profileImageUrl != null
                    ? NetworkImage(user.profileImageUrl!)
                    : null,
                child: user.profileImageUrl == null
                    ? Text(user.displayName[0])
                    : null,
              ),
              title: Text(user.displayName),
              subtitle: Text('@${user.username}'),
              trailing: _buildFollowButton(user),
              onTap: () {
                // 사용자 프로필로 이동
                close(context, user);
                Navigator.pushNamed(
                  context,
                  '/user-profile',
                  arguments: user,
                );
              },
            );
          },
        );
      },
    );
  }

  Widget _buildFollowButton(User user) {
    if (user.isCurrentUser) {
      return const SizedBox.shrink();
    }

    return OutlinedButton(
      onPressed: () {
        ref.read(usersProvider.notifier).toggleFollow(user.id);
      },
      style: OutlinedButton.styleFrom(
        foregroundColor: user.isFollowing ? Colors.grey : Colors.blue,
        side: BorderSide(
          color: user.isFollowing ? Colors.grey : Colors.blue,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      child: Text(user.isFollowing ? '팔로잉' : '팔로우'),
    );
  }
}

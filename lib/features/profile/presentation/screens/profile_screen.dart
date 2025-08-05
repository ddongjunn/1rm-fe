import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/presentation/widgets/bottom_navigation.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../social/domain/models/social_models.dart' as social;
import '../../../workout/domain/models/workout_record.dart';
import '../../../workout/presentation/providers/workout_history_provider.dart';

class ProfileScreen extends HookConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final workoutHistoryAsync = ref.watch(workoutHistoryProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('프로필'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              // 설정 화면으로 이동
            },
          ),
        ],
      ),
      bottomNavigationBar: const BottomNavigation(currentIndex: 4),
      body: authState.isLoading
          ? const Center(child: CircularProgressIndicator())
          : authState.error != null
              ? Center(
                  child: Text('오류: ${authState.error}'),
                )
              : _buildProfileContent(context, ref, authState, workoutHistoryAsync),
    );
  }

  Widget _buildProfileContent(
    BuildContext context,
    WidgetRef ref,
    AuthState authState,
    AsyncValue<List<WorkoutRecord>> workoutHistoryAsync,
  ) {
    final user = authState.user;
    
    if (user == null) {
      return const Center(
        child: Text('로그인이 필요합니다'),
      );
    }

    // 임시 사용자 데이터
    final userData = social.User(
      id: 'currentUser',
      username: user.email.split('@')[0],
      displayName: '${user.name ?? user.email.split('@')[0]}님',
      profileImageUrl: user.photoUrl ?? 'https://randomuser.me/api/portraits/men/22.jpg',
      bio: '1RM 앱을 사용하는 운동 애호가입니다.',
      followersCount: 42,
      followingCount: 56,
      isCurrentUser: true,
    );

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 프로필 헤더
          _buildProfileHeader(context, userData),

          const Divider(),
          
          // 최근 운동 기록
          _buildRecentWorkouts(context, ref, workoutHistoryAsync),

          const Divider(),
          
          // 통계 카드
          _buildWorkoutStats(context, ref, workoutHistoryAsync),

          const Divider(),
          
          // 목표 및 성취
          _buildGoalsAndAchievements(context),

          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context, social.User user) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 40,
                backgroundImage: user.profileImageUrl != null && user.profileImageUrl!.isNotEmpty
    ? NetworkImage(user.profileImageUrl!)
    : null,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user.displayName,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '@${user.username}',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text(
                          '팔로워 ${user.followersCount}',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(width: 16),
                        Text(
                          '팔로잉 ${user.followingCount}',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (user.bio != null && user.bio!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: Text(user.bio!),
            ),
          const SizedBox(height: 16),
          if (user.isCurrentUser)
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  // 프로필 편집 화면으로 이동
                },
                child: const Text('프로필 편집'),
              ),
            )
          else
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // 팔로우/언팔로우 기능
                },
                child: Text(user.isFollowing ? '언팔로우' : '팔로우'),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildWorkoutStats(
    BuildContext context,
    WidgetRef ref,
    AsyncValue<List<WorkoutRecord>> workoutHistoryAsync,
  ) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '운동 통계',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          workoutHistoryAsync.when(
            data: (records) {
              // 운동 통계 계산
              final totalWorkouts = records.length;
              final totalSets = records.fold<int>(
                0,
                (sum, record) => sum + (record.sets?.length ?? 0),
              );
              final totalExerciseTypes = records
                  .map((record) => record.exerciseName)
                  .whereType<String>()
                  .toSet()
                  .length;

              return _buildStatsRow(
                context,
                [
                  _buildStatCard(
                    context,
                    '총 운동 횟수',
                    totalWorkouts.toString(),
                    Icons.fitness_center,
                  ),
                  _buildStatCard(
                    context,
                    '총 세트 수',
                    totalSets.toString(),
                    Icons.repeat,
                  ),
                  _buildStatCard(
                    context,
                    '운동 종류',
                    totalExerciseTypes.toString(),
                    Icons.category,
                  ),
                ],
              );
            },
            loading: () => const Center(
              child: CircularProgressIndicator(),
            ),
            error: (error, stack) => Center(
              child: Text('오류: $error'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String label,
    String value,
    IconData icon,
  ) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(
              icon,
              size: 32,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsRow(BuildContext context, List<Widget> children) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: children,
    );
  }

  Widget _buildRecentWorkouts(
    BuildContext context,
    WidgetRef ref,
    AsyncValue<List<WorkoutRecord>> workoutHistoryAsync,
  ) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '최근 운동 기록',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/history');
                },
                child: const Text('전체보기'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          workoutHistoryAsync.when(
            data: (records) {
              if (records.isEmpty) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Text('운동 기록이 없습니다'),
                  ),
                );
              }

              // 최근 5개 기록만 표시
              final recentRecords = records.take(5).toList();

              return ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: recentRecords.length,
                itemBuilder: (context, index) {
                  final record = recentRecords[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    child: ListTile(
                      title: Text(record.exerciseName),
                      subtitle: Text(
                        '${record.sets.length}세트 · ${_formatDate(record.date)}',
                      ),
                      trailing: Text(
                        '최대 1RM: ${_getMaxOneRm(record)}kg',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onTap: () {
                        // TODO: 상세 화면으로 이동 구현
                        // context.go('/workout-detail/${record.id}');
                      },
                    ),
                  );
                },
              );
            },
            loading: () => const Center(
              child: CircularProgressIndicator(),
            ),
            error: (error, stack) => Center(
              child: Text('운동 기록을 불러오는 중 오류가 발생했습니다'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGoalsAndAchievements(BuildContext context) {
    // 임시 목표 및 성취 데이터
    final goals = [
      {'name': '벤치프레스 100kg', 'progress': 0.8},
      {'name': '스쿼트 150kg', 'progress': 0.6},
      {'name': '데드리프트 200kg', 'progress': 0.4},
    ];

    final achievements = [
      {'name': '첫 운동 기록', 'date': '2023년 5월 1일', 'icon': Icons.star},
      {'name': '10회 연속 운동', 'date': '2023년 6월 15일', 'icon': Icons.local_fire_department},
      {'name': '1RM 10% 향상', 'date': '2023년 7월 20일', 'icon': Icons.trending_up},
    ];

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 목표
          Text(
            '나의 목표',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          ...goals.map((goal) => _buildGoalItem(context, goal)),
          const SizedBox(height: 24),

          // 성취
          Text(
            '성취',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          ...achievements.map((achievement) => _buildAchievementItem(context, achievement)),
        ],
      ),
    );
  }

  Widget _buildGoalItem(BuildContext context, Map<String, dynamic> goal) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            goal['name'],
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 4),
          LinearProgressIndicator(
            value: goal['progress'],
            backgroundColor: Colors.grey[300],
            color: Theme.of(context).colorScheme.primary,
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
          const SizedBox(height: 4),
          Text(
            '${(goal['progress'] * 100).toInt()}% 달성',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  Widget _buildAchievementItem(BuildContext context, Map<String, dynamic> achievement) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.2),
        child: Icon(
          achievement['icon'],
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
      title: Text(achievement['name']),
      subtitle: Text(achievement['date']),
    );
  }

  // 날짜 포맷팅
  String _formatDate(DateTime date) {
    return '${date.year}년 ${date.month}월 ${date.day}일';
  }

  // 최대 1RM 계산
  String _getMaxOneRm(WorkoutRecord record) {
    double maxOneRm = 0;

    if (record.sets != null) {
      for (final set in record.sets!) {
        final oneRm = set.oneRm;
        if (oneRm != null && oneRm > maxOneRm) {
          maxOneRm = oneRm;
        }
      }
    }

    return maxOneRm.toStringAsFixed(1);
  }
}

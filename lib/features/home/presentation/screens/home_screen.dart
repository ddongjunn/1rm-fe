import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/config/app_router.dart';
import '../../../../core/presentation/widgets/bottom_navigation.dart';
import '../../../../core/presentation/widgets/app_top_navigation.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../workout/domain/models/workout_record.dart';
import '../../../workout/presentation/providers/workout_history_provider.dart';

class HomeScreen extends HookConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    
    // 로그아웃 함수
    void handleLogout() async {
      try {
        await ref.read(authProvider.notifier).signOut();
        if (context.mounted) {
          context.go(AppRoutes.login);
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: SelectableText.rich(
                TextSpan(
                  text: '로그아웃에 실패했습니다: $e',
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              backgroundColor: AppTheme.errorColor,
            ),
          );
        }
      }
    }

    return Scaffold(
      appBar: AppTopNavigation(
        title: '1RM',
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: handleLogout,
            tooltip: '로그아웃',
          ),
        ],
      ),
      bottomNavigationBar: const BottomNavigation(currentIndex: 0),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(workoutHistoryProvider);
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 사용자 환영 메시지
                if (authState.user != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 24.0),
                    child: Text(
                      '안녕하세요, ${authState.user!.name ?? authState.user!.email}님!',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                
                // 오늘의 요약 카드
                _buildTodaySummaryCard(context, ref),
                const SizedBox(height: 16),
                
                // 개인 기록 Top 3
                _buildPersonalRecordsCard(context, ref),
                const SizedBox(height: 16),
                
                // 최근 활동
                _buildRecentActivityCard(context, ref),
                const SizedBox(height: 16),
                
                // 빠른 액션 버튼들
                _buildQuickActions(context),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // 오늘의 요약 카드
  Widget _buildTodaySummaryCard(BuildContext context, WidgetRef ref) {
    final today = DateTime.now();
    final todayStart = DateTime(today.year, today.month, today.day);
    final todayEnd = todayStart.add(const Duration(days: 1));
    
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.today, color: Theme.of(context).colorScheme.primary),
                const SizedBox(width: 8),
                Text(
                  '오늘의 요약',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Consumer(
              builder: (context, ref, child) {
                final workoutHistoryAsync = ref.watch(workoutHistoryProvider);
                return workoutHistoryAsync.when(
                  data: (records) {
                    final todayRecords = records.where((record) {
                      return record.date.isAfter(todayStart) && record.date.isBefore(todayEnd);
                    }).toList();
                    
                    final totalSets = todayRecords.fold<int>(
                      0,
                      (sum, record) => sum + (record.sets?.length ?? 0),
                    );
                    
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildSummaryItem('운동 횟수', '${todayRecords.length}회', Icons.fitness_center),
                        _buildSummaryItem('총 세트', '${totalSets}세트', Icons.repeat),
                        _buildSummaryItem('목표 달성', '75%', Icons.track_changes),
                      ],
                    );
                  },
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (error, stack) => Text('오류: $error'),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildSummaryItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, size: 24, color: Colors.blue),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }
  
  // 개인 기록 Top 3 카드
  Widget _buildPersonalRecordsCard(BuildContext context, WidgetRef ref) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.emoji_events, color: Colors.amber),
                const SizedBox(width: 8),
                Text(
                  '개인 기록 Top 3',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Consumer(
              builder: (context, ref, child) {
                final workoutHistoryAsync = ref.watch(workoutHistoryProvider);
                return workoutHistoryAsync.when(
                  data: (records) {
                    // 운동별 최고 1RM 계산
                    final Map<String, double> maxOneRmByExercise = {};
                    
                    for (final record in records) {
                      if (record.sets != null) {
                        for (final set in record.sets!) {
                          final oneRm = set.oneRm;
                          if (oneRm != null) {
                            final currentMax = maxOneRmByExercise[record.exerciseName] ?? 0;
                            if (oneRm > currentMax) {
                              maxOneRmByExercise[record.exerciseName] = oneRm;
                            }
                          }
                        }
                      }
                    }
                    
                    // Top 3 추출
                    final sortedEntries = maxOneRmByExercise.entries.toList()
                      ..sort((a, b) => b.value.compareTo(a.value));
                    final top3 = sortedEntries.take(3).toList();
                    
                    if (top3.isEmpty) {
                      return const Text('아직 기록이 없습니다');
                    }
                    
                    return Column(
                      children: top3.asMap().entries.map((entry) {
                        final index = entry.key;
                        final exerciseEntry = entry.value;
                        final medals = ['🥇', '🥈', '🥉'];
                        
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            children: [
                              Text(medals[index], style: const TextStyle(fontSize: 20)),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  exerciseEntry.key,
                                  style: const TextStyle(fontWeight: FontWeight.w500),
                                ),
                              ),
                              Text(
                                '${exerciseEntry.value.toStringAsFixed(1)}kg',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.blue,
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    );
                  },
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (error, stack) => Text('오류: $error'),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
  
  // 최근 활동 카드
  Widget _buildRecentActivityCard(BuildContext context, WidgetRef ref) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.timeline, color: Colors.green),
                const SizedBox(width: 8),
                Text(
                  '최근 7일 활동',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Consumer(
              builder: (context, ref, child) {
                final workoutHistoryAsync = ref.watch(workoutHistoryProvider);
                return workoutHistoryAsync.when(
                  data: (records) {
                    final now = DateTime.now();
                    final weekAgo = now.subtract(const Duration(days: 7));
                    
                    final recentRecords = records.where((record) {
                      return record.date.isAfter(weekAgo);
                    }).toList();
                    
                    final totalWorkouts = recentRecords.length;
                    final totalVolume = recentRecords.fold<double>(
                      0,
                      (sum, record) {
                        if (record.sets != null) {
                          return sum + record.sets!.fold<double>(
                            0,
                            (setSum, set) => setSum + (set.weight * set.reps),
                          );
                        }
                        return sum;
                      },
                    );
                    
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildActivityItem('운동 일수', '$totalWorkouts일'),
                        _buildActivityItem('총 볼륨', '${totalVolume.toStringAsFixed(0)}kg'),
                        _buildActivityItem('평균/일', '${totalWorkouts > 0 ? (totalVolume / totalWorkouts).toStringAsFixed(0) : 0}kg'),
                      ],
                    );
                  },
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (error, stack) => Text('오류: $error'),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildActivityItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }
  
  // 빠른 액션 버튼들
  Widget _buildQuickActions(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '빠른 액션',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildActionButton(
                  context,
                  '운동 시작',
                  Icons.play_arrow,
                  Colors.blue,
                  () => context.go(AppRoutes.workoutRecord),
                ),
                _buildActionButton(
                  context,
                  '기록 보기',
                  Icons.history,
                  Colors.green,
                  () => context.go(AppRoutes.history),
                ),
                _buildActionButton(
                  context,
                  '분석',
                  Icons.analytics,
                  Colors.purple,
                  () => context.go(AppRoutes.analysis),
                ),
                _buildActionButton(
                  context,
                  '소셜',
                  Icons.people,
                  Colors.orange,
                  () => context.go(AppRoutes.social),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildActionButton(
    BuildContext context,
    String label,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: color.withOpacity(0.3)),
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/presentation/widgets/bottom_navigation.dart';
import '../../../../core/presentation/widgets/app_top_navigation.dart';
import '../../domain/models/ranking_models.dart';
import '../providers/ranking_providers.dart';

class RankingScreen extends HookConsumerWidget {
  const RankingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rankingFilter = ref.watch(rankingFilterStateProvider);
    final rankingsAsync = ref.watch(followingRankingsProvider);
    final exercises = ref.watch(exerciseListProvider);
    
    return Scaffold(
      appBar: const AppTopNavigation(title: '랭킹'),
      bottomNavigationBar: const BottomNavigation(currentIndex: 4),
      body: Column(
        children: [
          // 필터 옵션
          _buildFilterSection(context, ref, rankingFilter, exercises),
          
          // 랭킹 목록
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                ref.invalidate(followingRankingsProvider);
              },
              child: rankingsAsync.when(
                data: (rankings) {
                  if (rankings.isEmpty) {
                    return _buildEmptyState(context);
                  }
                  
                  return _buildRankingList(context, rankings);
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, stack) => Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error_outline, color: Colors.red, size: 48),
                      const SizedBox(height: 16),
                      Text('오류가 발생했습니다', style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 8),
                      Text(error.toString(), textAlign: TextAlign.center),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: () => ref.invalidate(followingRankingsProvider),
                        child: const Text('다시 시도'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildFilterSection(
    BuildContext context, 
    WidgetRef ref, 
    RankingFilter filter,
    List<String> exercises,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 운동 종류 선택
          Row(
            children: [
              const Icon(Icons.fitness_center, size: 20),
              const SizedBox(width: 8),
              const Text('운동 종류:', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(width: 16),
              Expanded(
                child: DropdownButton<String>(
                  value: filter.exerciseName,
                  isExpanded: true,
                  underline: Container(
                    height: 1,
                    color: Theme.of(context).colorScheme.primary.withOpacity(0.5),
                  ),
                  onChanged: (value) {
                    if (value != null) {
                      ref.read(rankingFilterStateProvider.notifier).updateExercise(value);
                      ref.read(followingRankingsProvider.notifier).reloadRankings();
                    }
                  },
                  items: exercises.map((exercise) {
                    return DropdownMenuItem<String>(
                      value: exercise,
                      child: Text(exercise),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 16),
          
          // 기간 및 랭킹 타입 필터
          Row(
            children: [
              // 기간 필터
              Expanded(
                child: DropdownButton<RankingTimeRange>(
                  value: filter.timeRange,
                  isExpanded: true,
                  underline: Container(
                    height: 1,
                    color: Theme.of(context).colorScheme.primary.withOpacity(0.5),
                  ),
                  onChanged: (value) {
                    if (value != null) {
                      ref.read(rankingFilterStateProvider.notifier).updateTimeRange(value);
                      ref.read(followingRankingsProvider.notifier).reloadRankings();
                    }
                  },
                  items: RankingTimeRange.values.map((timeRange) {
                    return DropdownMenuItem<RankingTimeRange>(
                      value: timeRange,
                      child: Row(
                        children: [
                          const Icon(Icons.calendar_today, size: 16),
                          const SizedBox(width: 8),
                          Text(timeRange.displayName),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
              
              const SizedBox(width: 16),
              
              // 랭킹 타입 필터
              Expanded(
                child: DropdownButton<RankingType>(
                  value: filter.rankingType,
                  isExpanded: true,
                  underline: Container(
                    height: 1,
                    color: Theme.of(context).colorScheme.primary.withOpacity(0.5),
                  ),
                  onChanged: (value) {
                    if (value != null) {
                      ref.read(rankingFilterStateProvider.notifier).updateRankingType(value);
                      ref.read(followingRankingsProvider.notifier).reloadRankings();
                    }
                  },
                  items: RankingType.values.map((type) {
                    return DropdownMenuItem<RankingType>(
                      value: type,
                      child: Row(
                        children: [
                          const Icon(Icons.sort, size: 16),
                          const SizedBox(width: 8),
                          Text(type.displayName),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
  
  Widget _buildRankingList(BuildContext context, List<UserRanking> rankings) {
    final numberFormat = NumberFormat('#,##0.0');
    
    return ListView.builder(
      padding: const EdgeInsets.only(top: 8),
      itemCount: rankings.length,
      itemBuilder: (context, index) {
        final ranking = rankings[index];
        final rank = index + 1;
        
        // 랭킹 아이템 카드
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          color: ranking.isCurrentUser 
              ? Theme.of(context).colorScheme.primaryContainer.withOpacity(0.3)
              : null,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: ranking.isCurrentUser
                ? BorderSide(color: Theme.of(context).colorScheme.primary, width: 1.5)
                : BorderSide.none,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            child: Row(
              children: [
                // 순위
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: _getRankColor(rank),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '$rank',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
                
                const SizedBox(width: 16),
                
                // 프로필 이미지
                CircleAvatar(
                  radius: 20,
                  backgroundImage: ranking.profileImageUrl != null
                      ? NetworkImage(ranking.profileImageUrl!)
                      : null,
                  child: ranking.profileImageUrl == null
                      ? const Icon(Icons.person)
                      : null,
                ),
                
                const SizedBox(width: 12),
                
                // 사용자 정보
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            ranking.displayName,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          if (ranking.isCurrentUser)
                            Container(
                              margin: const EdgeInsets.only(left: 8),
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: Theme.of(context).colorScheme.primary,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Text(
                                '나',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '@${ranking.username}',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                
                // 기록 정보
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${numberFormat.format(ranking.oneRm)}kg',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${numberFormat.format(ranking.maxWeight)}kg × ${ranking.reps}회',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                        fontSize: 14,
                      ),
                    ),
                    if (ranking.achievedAt != null)
                      Text(
                        DateFormat('yyyy.MM.dd').format(ranking.achievedAt!),
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
                          fontSize: 12,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
  
  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.emoji_events_outlined,
            size: 64,
            color: Colors.grey,
          ),
          const SizedBox(height: 16),
          Text(
            '랭킹 데이터가 없습니다',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.grey,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            '팔로우한 사람들의 운동 기록이 없거나\n필터 조건에 맞는 기록이 없습니다.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey,
                ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              // 팔로우 추천 화면으로 이동 또는 다른 액션
            },
            icon: const Icon(Icons.person_add),
            label: const Text('팔로우 추천'),
          ),
        ],
      ),
    );
  }
  
  Color _getRankColor(int rank) {
    switch (rank) {
      case 1:
        return Colors.amber.shade700; // 금메달
      case 2:
        return Colors.blueGrey.shade400; // 은메달
      case 3:
        return Colors.brown.shade400; // 동메달
      default:
        return Colors.grey.shade600;
    }
  }
}

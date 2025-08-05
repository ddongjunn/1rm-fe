import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/models/ranking_models.dart';
import '../../domain/models/social_models.dart';
import 'social_providers.dart';

part 'ranking_providers.g.dart';

// 테스트 데이터 - 실제로는 API에서 가져올 데이터
final _testRankings = [
  UserRanking(
    userId: 'user1',
    username: 'fitness_lover',
    displayName: '신우식',
    profileImageUrl: 'https://randomuser.me/api/portraits/men/32.jpg',
    exerciseName: '벤치프레스',
    maxWeight: 120.0,
    reps: 1,
    oneRm: 120.0,
    achievedAt: DateTime.now().subtract(const Duration(days: 5)),
  ),
  UserRanking(
    userId: 'user2',
    username: 'power_lifter',
    displayName: '선우캉',
    profileImageUrl: 'https://randomuser.me/api/portraits/women/44.jpg',
    exerciseName: '벤치프레스',
    maxWeight: 100.0,
    reps: 1,
    oneRm: 100.0,
    achievedAt: DateTime.now().subtract(const Duration(days: 2)),
  ),
  UserRanking(
    userId: 'user3',
    username: 'gym_rat',
    displayName: '아이라이크젤리',
    profileImageUrl: 'https://randomuser.me/api/portraits/men/67.jpg',
    exerciseName: '벤치프레스',
    maxWeight: 90.0,
    reps: 2,
    oneRm: 93.0,
    achievedAt: DateTime.now().subtract(const Duration(days: 10)),
  ),
  UserRanking(
    userId: 'user4',
    username: '신우식',
    displayName: '나',
    profileImageUrl: 'https://randomuser.me/api/portraits/men/22.jpg',
    exerciseName: '벤치프레스',
    maxWeight: 95.0,
    reps: 1,
    oneRm: 95.0,
    achievedAt: DateTime.now().subtract(const Duration(days: 1)),
    isCurrentUser: true,
  ),
  // 스쿼트 데이터
  UserRanking(
    userId: 'user1',
    username: 'fitness_lover',
    displayName: '헬스왕',
    profileImageUrl: 'https://randomuser.me/api/portraits/men/32.jpg',
    exerciseName: '스쿼트',
    maxWeight: 180.0,
    reps: 1,
    oneRm: 180.0,
    achievedAt: DateTime.now().subtract(const Duration(days: 7)),
  ),
  UserRanking(
    userId: 'user2',
    username: 'power_lifter',
    displayName: '바카림',
    profileImageUrl: 'https://randomuser.me/api/portraits/women/44.jpg',
    exerciseName: '스쿼트',
    maxWeight: 160.0,
    reps: 1,
    oneRm: 160.0,
    achievedAt: DateTime.now().subtract(const Duration(days: 3)),
  ),
  UserRanking(
    userId: 'user4',
    username: '신우식',
    displayName: '나',
    profileImageUrl: 'https://randomuser.me/api/portraits/men/22.jpg',
    exerciseName: '벤치프레스',
    maxWeight: 140.0,
    reps: 1,
    oneRm: 140.0,
    achievedAt: DateTime.now().subtract(const Duration(days: 2)),
    isCurrentUser: true,
  ),
  // 데드리프트 데이터
  UserRanking(
    userId: 'user1',
    username: 'fitness_lover',
    displayName: '머슬요정철민',
    profileImageUrl: 'https://randomuser.me/api/portraits/men/32.jpg',
    exerciseName: '벤치프레스',
    maxWeight: 220.0,
    reps: 1,
    oneRm: 220.0,
    achievedAt: DateTime.now().subtract(const Duration(days: 8)),
  ),
  UserRanking(
    userId: 'user4',
    username: 'current_user',
    displayName: '나',
    profileImageUrl: 'https://randomuser.me/api/portraits/men/22.jpg',
    exerciseName: '데드리프트',
    maxWeight: 200.0,
    reps: 1,
    oneRm: 200.0,
    achievedAt: DateTime.now().subtract(const Duration(days: 4)),
    isCurrentUser: true,
  ),
  UserRanking(
    userId: 'user3',
    username: 'gym_rat',
    displayName: '운동쥐',
    profileImageUrl: 'https://randomuser.me/api/portraits/men/67.jpg',
    exerciseName: '데드리프트',
    maxWeight: 180.0,
    reps: 1,
    oneRm: 180.0,
    achievedAt: DateTime.now().subtract(const Duration(days: 6)),
  ),
];

// 운동 종류 리스트
final exerciseListProvider = Provider<List<String>>((ref) {
  return ['벤치프레스', '스쿼트', '데드리프트', '오버헤드 프레스', '바벨 로우'];
});

// 랭킹 필터 프로바이더
@riverpod
class RankingFilterState extends _$RankingFilterState {
  @override
  RankingFilter build() {
    return const RankingFilter();
  }

  void updateExercise(String exerciseName) {
    state = state.copyWith(exerciseName: exerciseName);
  }

  void updateTimeRange(RankingTimeRange timeRange) {
    state = state.copyWith(timeRange: timeRange);
  }

  void updateRankingType(RankingType rankingType) {
    state = state.copyWith(rankingType: rankingType);
  }
}

// 팔로우 랭킹 프로바이더
@riverpod
class FollowingRankings extends _$FollowingRankings {
  @override
  Future<List<UserRanking>> build() async {
    final filter = ref.watch(rankingFilterStateProvider);

    // 실제로는 API 호출
    await Future.delayed(const Duration(seconds: 1));

    // 필터에 따라 데이터 필터링
    return _filterRankings(filter);
  }

  List<UserRanking> _filterRankings(RankingFilter filter) {
    // 1. 운동 종류로 필터링
    final filteredByExercise = _testRankings
        .where((ranking) => ranking.exerciseName == filter.exerciseName)
        .toList();

    // 2. 시간 범위로 필터링
    final startDate = filter.timeRange.startDate;
    final filteredByTime = filteredByExercise
        .where(
          (ranking) =>
              ranking.achievedAt != null &&
              ranking.achievedAt!.isAfter(startDate),
        )
        .toList();

    // 3. 랭킹 타입에 따라 정렬
    switch (filter.rankingType) {
      case RankingType.oneRm:
        filteredByTime.sort((a, b) => b.oneRm.compareTo(a.oneRm));
        break;
      case RankingType.volume:
        filteredByTime.sort(
          (a, b) => (b.maxWeight * b.reps).compareTo(a.maxWeight * a.reps),
        );
        break;
      case RankingType.frequency:
        // 실제로는 빈도 데이터를 가져와서 정렬해야 함
        // 여기서는 임시로 oneRm으로 정렬
        filteredByTime.sort((a, b) => b.oneRm.compareTo(a.oneRm));
        break;
    }

    return filteredByTime;
  }

  // 필터 변경 시 데이터 리로드
  Future<void> reloadRankings() async {
    ref.invalidateSelf();
  }
}

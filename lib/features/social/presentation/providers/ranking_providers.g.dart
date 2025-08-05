// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ranking_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$rankingFilterStateHash() =>
    r'73807492daeb25d07ccd530016b0027a04150c00';

/// See also [RankingFilterState].
@ProviderFor(RankingFilterState)
final rankingFilterStateProvider =
    AutoDisposeNotifierProvider<RankingFilterState, RankingFilter>.internal(
      RankingFilterState.new,
      name: r'rankingFilterStateProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$rankingFilterStateHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$RankingFilterState = AutoDisposeNotifier<RankingFilter>;
String _$followingRankingsHash() => r'09f630991df39bce3615152cbf97a8e9c47617bf';

/// See also [FollowingRankings].
@ProviderFor(FollowingRankings)
final followingRankingsProvider =
    AutoDisposeAsyncNotifierProvider<
      FollowingRankings,
      List<UserRanking>
    >.internal(
      FollowingRankings.new,
      name: r'followingRankingsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$followingRankingsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$FollowingRankings = AutoDisposeAsyncNotifier<List<UserRanking>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package

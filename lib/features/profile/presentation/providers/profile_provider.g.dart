// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$userProfileHash() => r'376d98061ac9269f57404b60a8f3ca0421025987';

/// See also [UserProfile].
@ProviderFor(UserProfile)
final userProfileProvider =
    AutoDisposeAsyncNotifierProvider<UserProfile, User>.internal(
      UserProfile.new,
      name: r'userProfileProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$userProfileHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$UserProfile = AutoDisposeAsyncNotifier<User>;
String _$userSettingsHash() => r'11eee611020e517274d0237204f5d127a6a6a8a7';

/// See also [UserSettings].
@ProviderFor(UserSettings)
final userSettingsProvider =
    AutoDisposeAsyncNotifierProvider<
      UserSettings,
      Map<String, dynamic>
    >.internal(
      UserSettings.new,
      name: r'userSettingsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$userSettingsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$UserSettings = AutoDisposeAsyncNotifier<Map<String, dynamic>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package

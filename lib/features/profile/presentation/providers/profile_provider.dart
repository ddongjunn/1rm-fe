import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../social/domain/models/social_models.dart';

part 'profile_provider.g.dart';

// 사용자 프로필 프로바이더
@riverpod
class UserProfile extends _$UserProfile {
  @override
  Future<User> build() async {
    // 실제로는 API 호출
    await Future.delayed(const Duration(seconds: 1));

    // 임시 사용자 데이터
    return const User(
      id: 'currentUser',
      username: '신우식',
      displayName: '현재 사용자',
      profileImageUrl: 'https://randomuser.me/api/portraits/men/22.jpg',
      bio: '1RM 앱을 사용하는 운동 애호가입니다.',
      followersCount: 42,
      followingCount: 56,
      isCurrentUser: true,
    );
  }

  // 프로필 업데이트
  Future<void> updateProfile({
    String? displayName,
    String? bio,
    String? profileImageUrl,
  }) async {
    state = const AsyncLoading();

    try {
      // 실제로는 API 호출
      await Future.delayed(const Duration(seconds: 1));

      final currentUser = state.value;
      if (currentUser == null) {
        throw Exception('사용자 정보를 찾을 수 없습니다');
      }

      final updatedUser = currentUser.copyWith(
        displayName: displayName ?? currentUser.displayName,
        bio: bio ?? currentUser.bio,
        profileImageUrl: profileImageUrl ?? currentUser.profileImageUrl,
      );

      state = AsyncData(updatedUser);
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }
}

// 사용자 설정 프로바이더
@riverpod
class UserSettings extends _$UserSettings {
  @override
  Future<Map<String, dynamic>> build() async {
    // 실제로는 API 호출 또는 로컬 스토리지에서 로드
    await Future.delayed(const Duration(seconds: 1));

    // 임시 설정 데이터
    return {
      'language': 'ko',
      'theme': 'system',
      'weightUnit': 'kg',
      'notifications': {
        'workout_reminder': true,
        'social_activity': true,
        'app_updates': false,
      },
    };
  }

  // 설정 업데이트
  Future<void> updateSettings(String key, dynamic value) async {
    state = const AsyncLoading();

    try {
      // 실제로는 API 호출 또는 로컬 스토리지에 저장
      await Future.delayed(const Duration(milliseconds: 500));

      final currentSettings = state.value;
      if (currentSettings == null) {
        throw Exception('설정을 찾을 수 없습니다');
      }

      final updatedSettings = Map<String, dynamic>.from(currentSettings);

      // 중첩된 설정 처리 (예: notifications.workout_reminder)
      if (key.contains('.')) {
        final keys = key.split('.');
        final parentKey = keys[0];
        final childKey = keys[1];

        if (updatedSettings.containsKey(parentKey) &&
            updatedSettings[parentKey] is Map) {
          final parentMap = Map<String, dynamic>.from(
            updatedSettings[parentKey],
          );
          parentMap[childKey] = value;
          updatedSettings[parentKey] = parentMap;
        }
      } else {
        updatedSettings[key] = value;
      }

      state = AsyncData(updatedSettings);
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }
}

import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_provider.g.dart';

// 사용자 모델
class User {
  final String id;
  final String email;
  final String? name;
  final String? photoUrl;

  User({
    required this.id,
    required this.email,
    this.name,
    this.photoUrl,
  });
}

// 인증 상태
class AuthState {
  final User? user;
  final bool isLoading;
  final String? error;

  const AuthState({
    this.user,
    this.isLoading = false,
    this.error,
  });

  AuthState copyWith({
    User? user,
    bool? isLoading,
    String? error,
  }) {
    return AuthState(
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

@riverpod
class Auth extends _$Auth {
  @override
  AuthState build() {
    // 앱 시작 시 자동 로그인 체크 (실제로는 토큰 저장소 등을 확인)
    _checkAutoLogin();
    return const AuthState();
  }
  
  // 자동 로그인 체크 (임시 구현)
  Future<void> _checkAutoLogin() async {
    // 실제로는 저장된 토큰이나 세션을 확인
    // 테스트를 위해 항상 로그인되지 않은 상태로 시작
  }
  
  // 테스트 계정 로그인 (user/1234)
  Future<void> signInWithTestAccount() async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      // 테스트 지연 (로딩 효과)
      await Future.delayed(const Duration(milliseconds: 800));
      
      // 테스트 사용자 데이터
      final user = User(
        id: 'test123',
        email: 'user@example.com',
        name: '테스트 사용자',
      );
      
      state = state.copyWith(user: user, isLoading: false);
      return;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: '테스트 계정 로그인 실패: ${e.toString()}',
      );
      rethrow;
    }
  }

  // 이메일 로그인
  Future<void> signInWithEmail(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      // TODO: 실제 로그인 API 연동
      await Future.delayed(const Duration(seconds: 2)); // 임시 지연

      // 임시 사용자 데이터
      final user = User(
        id: '1',
        email: email,
        name: '사용자',
      );

      state = state.copyWith(user: user, isLoading: false);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: '로그인에 실패했습니다: ${e.toString()}',
      );
      rethrow;
    }
  }

  // 구글 로그인
  Future<void> signInWithGoogle() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      // TODO: 실제 구글 로그인 API 연동
      await Future.delayed(const Duration(seconds: 2)); // 임시 지연

      // 임시 사용자 데이터
      final user = User(
        id: '2',
        email: 'google@example.com',
        name: '구글 사용자',
        photoUrl: 'https://via.placeholder.com/150',
      );

      state = state.copyWith(user: user, isLoading: false);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: '구글 로그인에 실패했습니다: ${e.toString()}',
      );
      rethrow;
    }
  }

  // 로그아웃
  Future<void> signOut() async {
    state = state.copyWith(isLoading: true);

    try {
      // TODO: 실제 로그아웃 API 연동
      await Future.delayed(const Duration(seconds: 1)); // 임시 지연
      state = const AuthState();
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: '로그아웃에 실패했습니다: ${e.toString()}',
      );
      rethrow;
    }
  }
}

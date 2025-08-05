import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

// 다국어 지원을 위한 클래스
class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  // 현재 로케일의 AppLocalizations 인스턴스를 반환하는 헬퍼 메서드
  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  // 지원하는 로케일 목록
  static const List<Locale> supportedLocales = [
    Locale('ko', 'KR'), // 한국어
    Locale('en', 'US'), // 영어
  ];

  // 번역 맵
  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'appName': '1RM App',
      'login': 'Login',
      'register': 'Register',
      'email': 'Email',
      'password': 'Password',
      'forgotPassword': 'Forgot Password?',
      'loginWithGoogle': 'Login with Google',
      'dontHaveAccount': 'Don\'t have an account?',
      'signUp': 'Sign Up',
      'home': 'Home',
      'workout': 'Workout',
      'history': 'History',
      'analysis': 'Analysis',
      'social': 'Social',
      'profile': 'Profile',
      'settings': 'Settings',
      'addRecord': 'Add Record',
      'selectWorkout': 'Select Workout',
      'weight': 'Weight',
      'reps': 'Reps',
      'oneRM': '1RM',
      'save': 'Save',
      'cancel': 'Cancel',
      'delete': 'Delete',
      'edit': 'Edit',
      'search': 'Search',
      'follow': 'Follow',
      'unfollow': 'Unfollow',
      'followers': 'Followers',
      'following': 'Following',
      'logout': 'Logout',
      'deleteAccount': 'Delete Account',
      'language': 'Language',
      'theme': 'Theme',
      'light': 'Light',
      'dark': 'Dark',
      'system': 'System',
    },
    'ko': {
      'appName': '1RM 앱',
      'login': '로그인',
      'register': '회원가입',
      'email': '이메일',
      'password': '비밀번호',
      'forgotPassword': '비밀번호를 잊으셨나요?',
      'loginWithGoogle': '구글로 로그인',
      'dontHaveAccount': '계정이 없으신가요?',
      'signUp': '가입하기',
      'home': '홈',
      'workout': '운동',
      'history': '기록',
      'analysis': '분석',
      'social': '소셜',
      'profile': '프로필',
      'settings': '설정',
      'addRecord': '기록 추가',
      'selectWorkout': '운동 선택',
      'weight': '무게',
      'reps': '횟수',
      'oneRM': '1RM',
      'save': '저장',
      'cancel': '취소',
      'delete': '삭제',
      'edit': '수정',
      'search': '검색',
      'follow': '팔로우',
      'unfollow': '언팔로우',
      'followers': '팔로워',
      'following': '팔로잉',
      'logout': '로그아웃',
      'deleteAccount': '계정 삭제',
      'language': '언어',
      'theme': '테마',
      'light': '라이트',
      'dark': '다크',
      'system': '시스템',
    },
  };

  // 번역된 문자열을 가져오는 메서드
  String translate(String key) {
    return _localizedValues[locale.languageCode]?[key] ?? key;
  }
}

// 로케일 대리자 클래스
class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'ko'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    Intl.defaultLocale = locale.languageCode;
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
}

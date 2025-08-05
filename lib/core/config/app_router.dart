import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/providers/auth_provider.dart';

import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/analysis/presentation/screens/analysis_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/workout/presentation/screens/workout_tab_screen.dart';
import '../../features/workout/presentation/screens/workout_record_screen.dart';
import '../../features/workout/presentation/screens/workout_detail_screen.dart';
import '../../features/social/presentation/screens/social_screen.dart';
import '../../features/social/presentation/screens/notifications_screen.dart';
import '../../features/social/presentation/screens/post_detail_screen.dart';
import '../../features/social/presentation/screens/ranking_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/profile/presentation/screens/user_profile_screen.dart';
import '../../features/social/domain/models/social_models.dart';
import '../../core/presentation/widgets/bottom_navigation.dart';

// 임시 화면 위젯들 (나중에 실제 구현으로 대체)
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  // 애니메이션 컨트롤러
  late AnimationController _animationController;
  late Animation<double> _fadeInAnimation;
  late Animation<double> _scaleAnimation;
  
  @override
  void initState() {
    super.initState();
    
    // 애니메이션 컨트롤러 초기화
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    
    // 페이드인 애니메이션
    _fadeInAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
    ));
    
    // 크기 애니메이션
    _scaleAnimation = Tween<double>(
      begin: 0.5,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.0, 0.5, curve: Curves.easeOutBack),
    ));
    
    // 애니메이션 시작
    _animationController.forward();
    
    // 인증 상태 확인 및 화면 이동
    _checkAuthAndNavigate();
  }
  
  // 인증 상태 확인 및 화면 이동
  Future<void> _checkAuthAndNavigate() async {
    // 애니메이션을 위해 지연
    await Future.delayed(const Duration(seconds: 2));
    
    // 테스트 계정으로 로그인 (user/1234)
    try {
      if (mounted) {
        // 테스트 계정으로 자동 로그인
        await ProviderScope.containerOf(context).read(authProvider.notifier).signInWithTestAccount();
        
        // 홈 화면으로 이동
        if (mounted) {
          context.go(AppRoutes.home);
        }
      }
    } catch (e) {
      // 로그인 실패 시 로그인 화면으로 이동
      if (mounted) {
        context.go(AppRoutes.login);
      }
    }
  }
  
  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Center(
        child: AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            return FadeTransition(
              opacity: _fadeInAnimation,
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // 앱 로고 또는 아이콘
                    Icon(
                      Icons.fitness_center,
                      size: 80,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(height: 24),
                    // 앱 이름
                    Text(
                      '1RM App',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                    ),
                    const SizedBox(height: 16),
                    // 로딩 인디케이터
                    const CircularProgressIndicator(),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// LoginScreen은 실제 구현으로 대체됨

// HomeScreen은 실제 구현으로 대체됨

// WorkoutRecordScreen은 실제 구현으로 대체됨

// HistoryScreen은 실제 구현으로 대체됨

// AnalysisScreen은 실제 구현으로 대체됨
// SocialScreen은 실제 구현으로 대체됨

// ProfileScreen은 실제 구현으로 대체됨

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('설정'),
      ),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('프로필 정보'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              context.push(AppRoutes.profile);
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.dark_mode),
            title: const Text('테마 설정'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // 테마 설정 화면으로 이동
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.notifications),
            title: const Text('알림 설정'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // 알림 설정 화면으로 이동
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text('앱 정보'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // 앱 정보 화면으로 이동
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('로그아웃', style: TextStyle(color: Colors.red)),
            onTap: () {
              // 로그아웃 기능 추가
            },
          ),
        ],
      ),
      bottomNavigationBar: const BottomNavigation(currentIndex: 0),
    );
  }
}

// 라우트 경로 상수
class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String home = '/home';
  static const String workoutRecord = '/workout-record';
  static const String workoutDetail = '/workout-detail/:id';
  static const String history = '/history';
  static const String analysis = '/analysis';
  static const String social = '/social';
  static const String profile = '/profile';
  static const String settings = '/settings';
  static const String ranking = '/ranking';
}

// GoRouter 설정
final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.splash,
  routes: [
    GoRoute(
      path: AppRoutes.splash,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: AppRoutes.login,
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: AppRoutes.home,
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: AppRoutes.workoutRecord,
      builder: (context, state) => const WorkoutRecordScreen(),
    ),
    GoRoute(
      path: AppRoutes.history,
      builder: (context, state) => const WorkoutTabScreen(),
    ),
    GoRoute(
      path: '/workout',
      builder: (context, state) => const WorkoutTabScreen(),
    ),
    GoRoute(
      path: '/workout-detail/:id',
      builder: (context, state) => WorkoutDetailScreen(
        recordId: state.pathParameters['id']!,
      ),
    ),
    GoRoute(
      path: AppRoutes.analysis,
      builder: (context, state) => const AnalysisScreen(),
    ),
    GoRoute(
      path: AppRoutes.social,
      pageBuilder: (context, state) => MaterialPage(
        key: state.pageKey,
        child: const SocialScreen(),
      ),
      routes: [
        GoRoute(
          path: 'notifications',
          pageBuilder: (context, state) => MaterialPage(
            key: state.pageKey,
            child: const NotificationsScreen(),
          ),
        ),
        GoRoute(
          path: 'post-detail',
          pageBuilder: (context, state) => MaterialPage(
            key: state.pageKey,
            child: PostDetailScreen(post: state.extra as Post),
          ),
        ),
        GoRoute(
          path: 'user-profile/:userId',
          pageBuilder: (context, state) => MaterialPage(
            key: state.pageKey,
            child: UserProfileScreen(userId: state.pathParameters['userId']!),
          ),
        ),
      ],
    ),
    GoRoute(
      path: AppRoutes.profile,
      builder: (context, state) => const ProfileScreen(),
    ),
    GoRoute(
      path: AppRoutes.settings,
      builder: (context, state) => const SettingsScreen(),
    ),
    GoRoute(
      path: AppRoutes.ranking,
      builder: (context, state) => const RankingScreen(),
    ),
  ],
);

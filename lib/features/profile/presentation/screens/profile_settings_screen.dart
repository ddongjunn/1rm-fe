import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../auth/presentation/providers/auth_provider.dart';
import '../providers/profile_provider.dart';

class ProfileSettingsScreen extends HookConsumerWidget {
  const ProfileSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('설정'),
      ),
      body: ListView(
        children: [
          // 계정 섹션
          _buildSectionHeader(context, '계정'),
          _buildSettingItem(
            context,
            '프로필 편집',
            Icons.person_outline,
            () {
              Navigator.pushNamed(context, '/edit-profile');
            },
          ),
          _buildSettingItem(
            context,
            '비밀번호 변경',
            Icons.lock_outline,
            () {
              Navigator.pushNamed(context, '/change-password');
            },
          ),
          _buildSettingItem(
            context,
            '알림 설정',
            Icons.notifications_outlined,
            () {
              Navigator.pushNamed(context, '/notification-settings');
            },
          ),

          const Divider(),

          // 앱 설정 섹션
          _buildSectionHeader(context, '앱 설정'),
          _buildSettingItem(
            context,
            '언어',
            Icons.language,
            () {
              _showLanguageDialog(context);
            },
          ),
          _buildSettingItem(
            context,
            '테마',
            Icons.brightness_6_outlined,
            () {
              _showThemeDialog(context);
            },
          ),
          _buildSettingItem(
            context,
            '단위 설정',
            Icons.straighten,
            () {
              _showUnitDialog(context);
            },
          ),

          const Divider(),

          // 지원 섹션
          _buildSectionHeader(context, '지원'),
          _buildSettingItem(
            context,
            '도움말',
            Icons.help_outline,
            () {
              // 도움말 화면으로 이동
            },
          ),
          _buildSettingItem(
            context,
            '피드백 보내기',
            Icons.feedback_outlined,
            () {
              // 피드백 화면으로 이동
            },
          ),
          _buildSettingItem(
            context,
            '개인정보 처리방침',
            Icons.privacy_tip_outlined,
            () {
              // 개인정보 처리방침 화면으로 이동
            },
          ),
          _buildSettingItem(
            context,
            '이용약관',
            Icons.description_outlined,
            () {
              // 이용약관 화면으로 이동
            },
          ),

          const Divider(),

          // 로그아웃 버튼
          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton(
              onPressed: () {
                _showLogoutDialog(context, ref);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('로그아웃'),
            ),
          ),

          // 계정 삭제 버튼
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextButton(
              onPressed: () {
                _showDeleteAccountDialog(context, ref);
              },
              style: TextButton.styleFrom(
                foregroundColor: Colors.red,
              ),
              child: const Text('계정 삭제'),
            ),
          ),

          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }

  Widget _buildSettingItem(
    BuildContext context,
    String title,
    IconData icon,
    VoidCallback onTap,
  ) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }

  // 언어 선택 다이얼로그
  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('언어 선택'),
        children: [
          _buildDialogOption(context, '한국어', () {
            // 언어 변경 로직
            Navigator.pop(context);
          }),
          _buildDialogOption(context, 'English', () {
            // 언어 변경 로직
            Navigator.pop(context);
          }),
          _buildDialogOption(context, '日本語', () {
            // 언어 변경 로직
            Navigator.pop(context);
          }),
          _buildDialogOption(context, '中文', () {
            // 언어 변경 로직
            Navigator.pop(context);
          }),
        ],
      ),
    );
  }

  // 테마 선택 다이얼로그
  void _showThemeDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('테마 선택'),
        children: [
          _buildDialogOption(context, '라이트 모드', () {
            // 테마 변경 로직
            Navigator.pop(context);
          }),
          _buildDialogOption(context, '다크 모드', () {
            // 테마 변경 로직
            Navigator.pop(context);
          }),
          _buildDialogOption(context, '시스템 설정', () {
            // 테마 변경 로직
            Navigator.pop(context);
          }),
        ],
      ),
    );
  }

  // 단위 선택 다이얼로그
  void _showUnitDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('단위 설정'),
        children: [
          _buildDialogOption(context, '킬로그램 (kg)', () {
            // 단위 변경 로직
            Navigator.pop(context);
          }),
          _buildDialogOption(context, '파운드 (lb)', () {
            // 단위 변경 로직
            Navigator.pop(context);
          }),
        ],
      ),
    );
  }

  // 다이얼로그 옵션 아이템
  Widget _buildDialogOption(
    BuildContext context,
    String title,
    VoidCallback onTap,
  ) {
    return SimpleDialogOption(
      onPressed: onTap,
      child: Text(title),
    );
  }

  // 로그아웃 확인 다이얼로그
  void _showLogoutDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('로그아웃'),
        content: const Text('정말 로그아웃하시겠습니까?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('취소'),
          ),
          TextButton(
            onPressed: () {
              // 로그아웃 로직
              ref.read(authProvider.notifier).signOut();
              Navigator.pop(context);
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/login',
                (route) => false,
              );
            },
            child: const Text('로그아웃'),
          ),
        ],
      ),
    );
  }

  // 계정 삭제 확인 다이얼로그
  void _showDeleteAccountDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('계정 삭제'),
        content: const Text(
          '계정을 삭제하면 모든 데이터가 영구적으로 삭제됩니다. 이 작업은 되돌릴 수 없습니다. 정말 계정을 삭제하시겠습니까?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('취소'),
          ),
          TextButton(
            onPressed: () {
              // 계정 삭제 로직
              Navigator.pop(context);
              _showDeleteAccountConfirmDialog(context, ref);
            },
            style: TextButton.styleFrom(
              foregroundColor: Colors.red,
            ),
            child: const Text('삭제'),
          ),
        ],
      ),
    );
  }

  // 계정 삭제 최종 확인 다이얼로그
  void _showDeleteAccountConfirmDialog(BuildContext context, WidgetRef ref) {
    final textController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('계정 삭제 확인'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              '계정을 삭제하려면 "삭제합니다"를 입력하세요.',
            ),
            const SizedBox(height: 16),
            TextField(
              controller: textController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: '삭제합니다',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('취소'),
          ),
          TextButton(
            onPressed: () {
              if (textController.text == '삭제합니다') {
                // 계정 삭제 로직
                Navigator.pop(context);
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/login',
                  (route) => false,
                );
              }
            },
            style: TextButton.styleFrom(
              foregroundColor: Colors.red,
            ),
            child: const Text('계정 삭제'),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../features/profile/presentation/providers/profile_provider.dart';
import '../../config/app_router.dart';

class AppTopNavigation extends HookConsumerWidget
    implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final bool showNotification;
  final VoidCallback? onNotificationTap;

  const AppTopNavigation({
    super.key,
    this.title = '',
    this.actions,
    this.showNotification = true,
    this.onNotificationTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userProfileAsync = ref.watch(userProfileProvider);

    return AppBar(
      leading: IconButton(
        icon: const Icon(Icons.menu),
        onPressed: () {
          context.push(AppRoutes.settings);
        },
      ),
      titleSpacing: 0,
      title: Row(
        children: [
          GestureDetector(
            onTap: () {
              context.push(AppRoutes.profile);
            },
            child: userProfileAsync.when(
              data: (user) => Text(
                user.username,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.normal,
                  color: Colors.grey,
                ),
              ),
              loading: () => const SizedBox.shrink(),
              error: (_, __) => const Text(
                '신우식',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.normal,
                  color: Colors.grey,
                ),
              ),
            ),
          ),
        ],
      ),
      actions: [
        if (showNotification)
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed:
                onNotificationTap ??
                () {
                  // 기본 알림 화면으로 이동
                  context.push('${AppRoutes.social}/notifications');
                },
          ),
        if (actions != null) ...actions!,
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

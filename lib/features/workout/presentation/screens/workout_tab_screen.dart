import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/config/app_router.dart';
import '../../../../core/presentation/widgets/bottom_navigation.dart';
import '../../../../core/presentation/widgets/app_top_navigation.dart';
import 'workout_history_screen.dart';

class WorkoutTabScreen extends HookConsumerWidget {
  const WorkoutTabScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Bottom navigation index for workout tab
    const workoutTabIndex = 1;

    return Scaffold(
      appBar: const AppTopNavigation(title: '운동'),
      body: const WorkoutHistoryScreen(),
      bottomNavigationBar: const BottomNavigation(currentIndex: workoutTabIndex),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push(AppRoutes.workoutRecord),
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}

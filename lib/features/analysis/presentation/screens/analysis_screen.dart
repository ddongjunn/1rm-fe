import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/presentation/widgets/bottom_navigation.dart';
import '../../../../core/presentation/widgets/app_top_navigation.dart';
import '../providers/analysis_provider.dart';
import '../widgets/one_rm_chart.dart';
import '../widgets/stats_card.dart';

class AnalysisScreen extends HookConsumerWidget {
  const AnalysisScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 분석 데이터 상태
    final analysisState = ref.watch(analysisProvider);
    
    // 선택된 운동 종류
    final selectedExercise = analysisState.selectedExercise;
    
    // 날짜 포맷터
    final dateFormat = DateFormat('yyyy년 MM월 dd일');
    
    // 새로고침 컨트롤러
    final refreshController = useRefreshController();
    
    // 새로고침 함수
    Future<void> onRefresh() async {
      await ref.read(analysisProvider.notifier).refreshData();
      refreshController.refreshCompleted();
    }
    
    return Scaffold(
      appBar: const AppTopNavigation(title: '분석'),
      bottomNavigationBar: const BottomNavigation(currentIndex: 2),
      body: analysisState.isLoading
          ? const Center(child: CircularProgressIndicator())
          : analysisState.error != null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.error_outline,
                        color: Colors.red,
                        size: 48,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        '오류가 발생했습니다',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        analysisState.error!,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: () => ref.read(analysisProvider.notifier).refreshData(),
                        child: const Text('다시 시도'),
                      ),
                    ],
                  ),
                )
              : analysisState.data.totalWorkouts == 0
                  ? const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.fitness_center,
                            size: 64,
                            color: Colors.grey,
                          ),
                          SizedBox(height: 16),
                          Text(
                            '아직 운동 기록이 없습니다',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            '운동을 기록하면 여기에 분석 결과가 표시됩니다',
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    )
                  : RefreshIndicator(
                      onRefresh: onRefresh,
                      child: ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 80),
                        children: [
                          // 기간 선택 카드
                          Card(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    '기간 선택',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      children: PeriodFilter.values.map((period) {
                                        final isSelected = period == analysisState.selectedPeriod;
                                        return Padding(
                                          padding: const EdgeInsets.only(right: 8),
                                          child: ChoiceChip(
                                            label: Text(period.label),
                                            selected: isSelected,
                                            onSelected: (_) {
                                              ref.read(analysisProvider.notifier).setPeriodFilter(period);
                                            },
                                            selectedColor: Theme.of(context).colorScheme.primary,
                                            labelStyle: TextStyle(
                                              color: isSelected ? Colors.white : null,
                                              fontWeight: isSelected ? FontWeight.bold : null,
                                            ),
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          
                          // 운동 종류 선택 드롭다운
                          if (analysisState.data.oneRmTrends.isNotEmpty) ...[
                            Card(
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      '운동 종류 선택',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    DropdownButtonFormField<String>(
                                      value: selectedExercise.isNotEmpty
                                          ? selectedExercise
                                          : null,
                                      decoration: const InputDecoration(
                                        border: OutlineInputBorder(),
                                        contentPadding: EdgeInsets.symmetric(
                                          horizontal: 16,
                                          vertical: 8,
                                        ),
                                      ),
                                      items: analysisState.data.oneRmTrends.keys
                                          .map((exercise) => DropdownMenuItem(
                                                value: exercise,
                                                child: Text(exercise),
                                              ))
                                          .toList(),
                                      onChanged: (value) {
                                        if (value != null) {
                                          ref.read(analysisProvider.notifier)
                                              .setSelectedExercise(value);
                                        }
                                      },
                                      hint: const Text('운동 종류를 선택하세요'),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                          ],
                          
                          // 1RM 추세 차트
                          if (selectedExercise.isNotEmpty &&
                              analysisState.data.oneRmTrends.containsKey(selectedExercise) &&
                              analysisState.data.oneRmTrends[selectedExercise]!.isNotEmpty) ...[
                            Card(
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '$selectedExercise 1RM 추세',
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    SizedBox(
                                      height: 250,
                                      child: OneRmChart(
                                        dataPoints: analysisState.data.oneRmTrends[selectedExercise]!,
                                        periodLabel: analysisState.selectedPeriod.label,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                          ],
                          
                          // 통계 카드 그리드
                          GridView.count(
                            crossAxisCount: 2,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            padding: EdgeInsets.zero,
                            mainAxisSpacing: 16,
                            crossAxisSpacing: 16,
                            childAspectRatio: 1.2,
                            children: [
                              // 총 운동 횟수
                              StatsCard(
                                title: '총 운동 횟수',
                                value: '${analysisState.data.totalWorkouts}회',
                                icon: Icons.calendar_today,
                              ),
                              
                              // 최대 1RM
                              if (selectedExercise.isNotEmpty &&
                                  analysisState.data.maxOneRms.containsKey(selectedExercise))
                                StatsCard(
                                  title: '$selectedExercise 최대 1RM',
                                  value: '${analysisState.data.maxOneRms[selectedExercise]!.toStringAsFixed(1)}kg',
                                  icon: Icons.fitness_center,
                                ),
                              
                              // 운동 빈도
                              if (selectedExercise.isNotEmpty &&
                                  analysisState.data.workoutCounts.containsKey(selectedExercise))
                                StatsCard(
                                  title: '$selectedExercise 운동 횟수',
                                  value: '${analysisState.data.workoutCounts[selectedExercise]}회',
                                  icon: Icons.repeat,
                                ),
                              
                              // 첫 운동일
                              if (analysisState.data.firstWorkoutDate != null)
                                StatsCard(
                                  title: '첫 운동일',
                                  value: dateFormat.format(analysisState.data.firstWorkoutDate!),
                                  icon: Icons.first_page,
                                ),
                              
                              // 마지막 운동일
                              if (analysisState.data.lastWorkoutDate != null)
                                StatsCard(
                                  title: '최근 운동일',
                                  value: dateFormat.format(analysisState.data.lastWorkoutDate!),
                                  icon: Icons.last_page,
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
    );
  }
}

// RefreshController 훅
RefreshController useRefreshController() {
  return use(const _RefreshControllerHook());
}

class _RefreshControllerHook extends Hook<RefreshController> {
  const _RefreshControllerHook();

  @override
  _RefreshControllerHookState createState() => _RefreshControllerHookState();
}

class _RefreshControllerHookState extends HookState<RefreshController, _RefreshControllerHook> {
  late final RefreshController controller;

  @override
  void initHook() {
    controller = RefreshController();
  }

  @override
  RefreshController build(BuildContext context) => controller;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}

// RefreshController 클래스 (pull-to-refresh 기능용)
class RefreshController {
  void refreshCompleted() {
    // 실제로는 pull-to-refresh 라이브러리의 컨트롤러를 사용할 예정
  }

  void dispose() {
    // 리소스 해제
  }
}

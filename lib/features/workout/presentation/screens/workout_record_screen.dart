import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:video_player/video_player.dart';

import '../../../../core/presentation/widgets/bottom_navigation.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/models/workout_record.dart';
import '../providers/workout_provider.dart';
import '../widgets/exercise_dropdown.dart';
import '../widgets/workout_set_card.dart';

class WorkoutRecordScreen extends HookConsumerWidget {
  const WorkoutRecordScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 운동 상태 관리
    final workoutState = ref.watch(workoutProvider);
    
    // 선택된 운동 종류
    final selectedExercise = useState(workoutState.exerciseNames.isNotEmpty ? workoutState.exerciseNames.first : '');
    
    // 운동 세트 목록
    final workoutSets = useState<List<WorkoutSet>>([
      const WorkoutSet(weight: 0, reps: 0),
    ]);
    
    // 노트
    final noteController = useTextEditingController();
    
    // 날짜 선택
    final selectedDate = useState(DateTime.now());
    
    // 폼 키
    final formKey = useMemoized(() => GlobalKey<FormState>());
    
    // 로딩 상태
    final isLoading = useState(false);
    
    // 미디어 파일 상태
    final selectedImage = useState<XFile?>(null);
    final selectedVideo = useState<XFile?>(null);
    final videoController = useState<VideoPlayerController?>(null);
    final isVideoInitialized = useState(false);

    // 비디오 컨트롤러 초기화
    useEffect(() {
      if (selectedVideo.value != null) {
        final controller = VideoPlayerController.file(File(selectedVideo.value!.path));
        controller.initialize().then((_) {
          videoController.value = controller;
          isVideoInitialized.value = true;
        });

        return () {
          controller.dispose();
          videoController.value = null;
          isVideoInitialized.value = false;
        };
      }
      return null;
    }, [selectedVideo.value?.path]);

    // 이미지 선택 함수
    Future<void> _pickImage() async {
      try {
        final picker = ImagePicker();
        final XFile? image = await picker.pickImage(
          source: ImageSource.gallery,
          imageQuality: 85,
        );
        if (image != null) {
          selectedImage.value = image;
          // 이미지를 선택하면 비디오는 해제
          selectedVideo.value = null;
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('이미지 선택 중 오류가 발생했습니다: ${e.toString()}'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }

    // 비디오 선택 함수
    Future<void> _pickVideo() async {
      try {
        final picker = ImagePicker();
        final XFile? video = await picker.pickVideo(
          source: ImageSource.gallery,
        );
        if (video != null) {
          selectedVideo.value = video;
          // 비디오를 선택하면 이미지는 해제
          selectedImage.value = null;
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('비디오 선택 중 오류가 발생했습니다: ${e.toString()}'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }

    // 미디어 제거 함수
    void _removeMedia() {
      selectedImage.value = null;
      selectedVideo.value = null;
      videoController.value?.dispose();
      videoController.value = null;
      isVideoInitialized.value = false;
    }

    // 날짜 선택 함수
    Future<void> _selectDate(BuildContext context) async {
      final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: selectedDate.value,
        firstDate: DateTime(2020),
        lastDate: DateTime(2030),
      );
      if (picked != null && picked != selectedDate.value) {
        selectedDate.value = picked;
      }
    }

    // 세트 추가 함수
    void _addSet() {
      workoutSets.value = [
        ...workoutSets.value,
        const WorkoutSet(weight: 0, reps: 0),
      ];
    }

    // 세트 삭제 함수
    void _removeSet(int index) {
      if (workoutSets.value.length > 1) {
        final newSets = List<WorkoutSet>.from(workoutSets.value);
        newSets.removeAt(index);
        workoutSets.value = newSets;
      }
    }

    // 세트 업데이트 함수
    void _updateSet(int index, WorkoutSet newSet) {
      final newSets = List<WorkoutSet>.from(workoutSets.value);
      newSets[index] = newSet;
      workoutSets.value = newSets;
    }

    // 운동 기록 저장 함수
    Future<void> _saveWorkoutRecord() async {
      if (!formKey.currentState!.validate()) return;
      
      if (selectedExercise.value.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('운동 종류를 선택해주세요'),
            backgroundColor: AppTheme.errorColor,
          ),
        );
        return;
      }
      
      // 모든 세트에 무게와 횟수가 입력되었는지 확인
      bool isValid = true;
      for (final set in workoutSets.value) {
        if (set.weight <= 0 || set.reps <= 0) {
          isValid = false;
          break;
        }
      }
      
      if (!isValid) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('모든 세트에 유효한 무게와 횟수를 입력해주세요'),
            backgroundColor: AppTheme.errorColor,
          ),
        );
        return;
      }
      
      isLoading.value = true;
      
      try {
        // 운동 기록 생성
        final record = WorkoutRecord(
          exerciseName: selectedExercise.value,
          sets: workoutSets.value,
          date: selectedDate.value,
          note: noteController.text.isEmpty ? null : noteController.text,
          imagePath: selectedImage.value?.path,
          videoPath: selectedVideo.value?.path,
        );
        
        // 운동 기록 저장
        await ref.read(workoutProvider.notifier).addWorkoutRecord(record);
        
        if (context.mounted) {
          // 성공 메시지 표시
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('운동 기록이 저장되었습니다'),
              backgroundColor: Colors.green,
            ),
          );
          
          // 홈 화면으로 이동
          context.go('/home');
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: SelectableText.rich(
                TextSpan(
                  text: '운동 기록 저장에 실패했습니다: $e',
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              backgroundColor: AppTheme.errorColor,
            ),
          );
        }
      } finally {
        isLoading.value = false;
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('운동 기록'),
        actions: [
          IconButton(
            onPressed: isLoading.value ? null : _saveWorkoutRecord,
            icon: isLoading.value
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Icon(Icons.save),
          ),
        ],
      ),
      body: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // 날짜 선택
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const Icon(Icons.calendar_today),
                    const SizedBox(width: 16),
                    Text(
                      DateFormat('yyyy년 MM월 dd일').format(selectedDate.value),
                      style: const TextStyle(fontSize: 16),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () => _selectDate(context),
                      child: const Text('날짜 변경'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            
            // 운동 종류 선택
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '운동 종류',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ExerciseDropdown(
                      exercises: workoutState.exerciseNames,
                      selectedExercise: selectedExercise.value,
                      onChanged: (value) {
                        if (value != null) {
                          selectedExercise.value = value;
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            
            // 세트 목록
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          '세트',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        IconButton(
                          onPressed: _addSet,
                          icon: const Icon(Icons.add),
                          tooltip: '세트 추가',
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: workoutSets.value.length,
                      separatorBuilder: (context, index) => const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        return WorkoutSetCard(
                          index: index,
                          set: workoutSets.value[index],
                          onUpdate: (newSet) => _updateSet(index, newSet),
                          onRemove: () => _removeSet(index),
                          showRemoveButton: workoutSets.value.length > 1,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            
            // 미디어 첨부
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '미디어 첨부 (선택사항)',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    
                    // 미디어 선택 버튼
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: _pickImage,
                            icon: const Icon(Icons.photo_library),
                            label: const Text('사진 선택'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: _pickVideo,
                            icon: const Icon(Icons.videocam),
                            label: const Text('동영상 선택'),
                          ),
                        ),
                      ],
                    ),
                    
                    // 미디어 미리보기
                    if (selectedImage.value != null || selectedVideo.value != null) ...[
                      const SizedBox(height: 16),
                      Stack(
                        children: [
                          // 이미지 미리보기
                          if (selectedImage.value != null)
                            Container(
                              width: double.infinity,
                              height: 200,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                image: DecorationImage(
                                  image: FileImage(File(selectedImage.value!.path)),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          
                          // 비디오 미리보기
                          if (selectedVideo.value != null && videoController.value != null && isVideoInitialized.value)
                            Container(
                              width: double.infinity,
                              height: 200,
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: AspectRatio(
                                aspectRatio: videoController.value!.value.aspectRatio,
                                child: VideoPlayer(videoController.value!),
                              ),
                            ),
                          
                          // 미디어 제거 버튼
                          Positioned(
                            top: 8,
                            right: 8,
                            child: Container(
                              decoration: const BoxDecoration(
                                color: Colors.black54,
                                shape: BoxShape.circle,
                              ),
                              child: IconButton(
                                icon: const Icon(Icons.close, color: Colors.white, size: 20),
                                onPressed: _removeMedia,
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(),
                              ),
                            ),
                          ),
                          
                          // 비디오 재생 버튼
                          if (selectedVideo.value != null && videoController.value != null && isVideoInitialized.value)
                            Center(
                              child: IconButton(
                                icon: Icon(
                                  videoController.value!.value.isPlaying ? Icons.pause : Icons.play_arrow,
                                  color: Colors.white,
                                  size: 48,
                                ),
                                onPressed: () {
                                  if (videoController.value!.value.isPlaying) {
                                    videoController.value!.pause();
                                  } else {
                                    videoController.value!.play();
                                  }
                                },
                              ),
                            ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            
            // 노트
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '노트',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: noteController,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        hintText: '운동에 대한 메모를 남겨보세요 (선택사항)',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const BottomNavigation(currentIndex: 1),
    );
  }
}

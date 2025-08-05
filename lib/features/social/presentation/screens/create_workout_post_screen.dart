import 'dart:io';

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../domain/models/social_models.dart' as social;
import '../providers/social_providers.dart';

class CreateWorkoutPostScreen extends HookConsumerWidget {
  const CreateWorkoutPostScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final contentController = TextEditingController();
    final exerciseController = TextEditingController();
    final weightController = TextEditingController();
    final repsController = TextEditingController();
    
    File? selectedImage;
    File? selectedVideo;
    bool hasVoting = false;
    social.PostType postType = social.PostType.workout;

    return Scaffold(
      appBar: AppBar(
        title: const Text('운동 기록 공유'),
        actions: [
          TextButton(
            onPressed: () async {
              if (contentController.text.trim().isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('내용을 입력해주세요')),
                );
                return;
              }

              try {
                // TODO: 실제 게시물 생성 로직 구현
                final post = social.Post(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  userId: 'current_user_id', // 실제 사용자 ID
                  username: 'current_username', // 실제 사용자명
                  content: contentController.text.trim(),
                  imageUrl: selectedImage?.path,
                  videoUrl: selectedVideo?.path,
                  hasVoting: hasVoting,
                  exerciseName: exerciseController.text.trim().isNotEmpty 
                      ? exerciseController.text.trim() 
                      : null,
                  weight: weightController.text.trim().isNotEmpty 
                      ? double.tryParse(weightController.text.trim()) 
                      : null,
                  reps: repsController.text.trim().isNotEmpty 
                      ? int.tryParse(repsController.text.trim()) 
                      : null,
                  createdAt: DateTime.now(),
                );

                // await ref.read(socialProvider.notifier).createPost(post);
                
                if (context.mounted) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('게시물이 공유되었습니다')),
                  );
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('오류가 발생했습니다: $e')),
                  );
                }
              }
            },
            child: const Text('공유'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 게시물 타입 선택
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '게시물 타입',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    StatefulBuilder(
                      builder: (context, setState) {
                        return Column(
                          children: [
                            RadioListTile<social.PostType>(
                              title: const Text('일반 운동 기록'),
                              subtitle: const Text('운동 기록을 단순히 공유합니다'),
                              value: social.PostType.workout,
                              groupValue: postType,
                              onChanged: (value) {
                                setState(() {
                                  postType = value!;
                                  hasVoting = false;
                                });
                              },
                            ),
                            RadioListTile<social.PostType>(
                              title: const Text('폼 체크 요청'),
                              subtitle: const Text('다른 사용자들에게 폼 평가를 요청합니다'),
                              value: social.PostType.formCheck,
                              groupValue: postType,
                              onChanged: (value) {
                                setState(() {
                                  postType = value!;
                                  hasVoting = true;
                                });
                              },
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // 운동 정보 입력
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '운동 정보',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: exerciseController,
                      decoration: const InputDecoration(
                        labelText: '운동 종목',
                        hintText: '예: 벤치프레스, 스쿼트, 데드리프트',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: weightController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: '중량 (kg)',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            controller: repsController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: '횟수',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // 미디어 업로드
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '미디어 첨부',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () async {
                              final picker = ImagePicker();
                              final image = await picker.pickImage(
                                source: ImageSource.gallery,
                              );
                              if (image != null) {
                                // setState(() {
                                //   selectedImage = File(image.path);
                                //   selectedVideo = null; // 이미지 선택 시 비디오 초기화
                                // });
                              }
                            },
                            icon: const Icon(Icons.photo),
                            label: const Text('사진 선택'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () async {
                              final picker = ImagePicker();
                              final video = await picker.pickVideo(
                                source: ImageSource.gallery,
                              );
                              if (video != null) {
                                // setState(() {
                                //   selectedVideo = File(video.path);
                                //   selectedImage = null; // 비디오 선택 시 이미지 초기화
                                // });
                              }
                            },
                            icon: const Icon(Icons.videocam),
                            label: const Text('동영상 선택'),
                          ),
                        ),
                      ],
                    ),
                    if (selectedImage != null) ...[
                      const SizedBox(height: 12),
                      Container(
                        height: 200,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          image: DecorationImage(
                            image: FileImage(selectedImage!),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: Stack(
                          children: [
                            Positioned(
                              top: 8,
                              right: 8,
                              child: IconButton(
                                onPressed: () {
                                  // setState(() {
                                  //   selectedImage = null;
                                  // });
                                },
                                icon: const Icon(Icons.close),
                                style: IconButton.styleFrom(
                                  backgroundColor: Colors.black54,
                                  foregroundColor: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    if (selectedVideo != null) ...[
                      const SizedBox(height: 12),
                      Container(
                        height: 200,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Colors.grey[300],
                        ),
                        child: Stack(
                          children: [
                            const Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.play_circle_outline, size: 64),
                                  SizedBox(height: 8),
                                  Text('동영상이 선택되었습니다'),
                                ],
                              ),
                            ),
                            Positioned(
                              top: 8,
                              right: 8,
                              child: IconButton(
                                onPressed: () {
                                  // setState(() {
                                  //   selectedVideo = null;
                                  // });
                                },
                                icon: const Icon(Icons.close),
                                style: IconButton.styleFrom(
                                  backgroundColor: Colors.black54,
                                  foregroundColor: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // 내용 입력
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '내용',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: contentController,
                      maxLines: 5,
                      decoration: InputDecoration(
                        hintText: postType == social.PostType.formCheck
                            ? '폼 체크를 요청하는 내용을 작성해주세요...'
                            : '운동 기록에 대한 내용을 작성해주세요...',
                        border: const OutlineInputBorder(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // 폼 체크 요청 안내
            if (postType == social.PostType.formCheck)
              Card(
                color: Colors.blue[50],
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.info, color: Colors.blue[700]),
                          const SizedBox(width: 8),
                          Text(
                            '폼 체크 요청',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Colors.blue[700],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '다른 사용자들이 회원님의 운동 폼을 평가할 수 있습니다.\n'
                        '• 랩(Rep): 좋은 폼\n'
                        '• 노랩(No Rep): 개선이 필요한 폼',
                        style: TextStyle(color: Colors.blue[700]),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

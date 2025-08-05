import 'dart:io';

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:image_picker/image_picker.dart';


import '../providers/social_providers.dart';

class CreatePostScreen extends HookConsumerWidget {
  const CreatePostScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final contentController = TextEditingController();
    final tagsController = TextEditingController();
    
    // 상태 변수들
    final isFormCheckEnabled = ValueNotifier<bool>(false);
    final selectedImage = ValueNotifier<File?>(null);
    final selectedVideo = ValueNotifier<File?>(null);
    
    // 이미지 선택 함수
    Future<void> pickImage() async {
      final picker = ImagePicker();
      final pickedImage = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );
      
      if (pickedImage != null) {
        selectedImage.value = File(pickedImage.path);
        selectedVideo.value = null; // 이미지 선택 시 비디오 초기화
      }
    }
    
    // 비디오 선택 함수
    Future<void> pickVideo() async {
      final picker = ImagePicker();
      final pickedVideo = await picker.pickVideo(
        source: ImageSource.gallery,
        maxDuration: const Duration(minutes: 1), // 최대 1분
      );
      
      if (pickedVideo != null) {
        selectedVideo.value = File(pickedVideo.path);
        selectedImage.value = null; // 비디오 선택 시 이미지 초기화
      }
    }
    
    // 게시물 생성 함수
    void createPost() {
      final content = contentController.text.trim();
      final tagsText = tagsController.text.trim();
      
      if (content.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('내용을 입력해주세요')),
        );
        return;
      }
      
      final tags = tagsText.isNotEmpty
          ? tagsText.split(',').map((tag) => tag.trim()).toList()
          : <String>[];
      
      // 게시물 생성 로직
      try {
        ref.read(feedProvider.notifier).createPost(
          content, 
          tags, 
          selectedImage.value?.path ?? selectedVideo.value?.path,
          hasVoting: isFormCheckEnabled.value,
        );
        
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('게시물이 등록되었습니다')),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('오류가 발생했습니다: $e')),
        );
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('게시물 작성'),
        actions: [
          TextButton(
            onPressed: createPost,
            child: const Text('게시'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 미디어 첨부 섹션
            Card(
              margin: const EdgeInsets.only(bottom: 16),
              child: Padding(
                padding: const EdgeInsets.all(16),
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
                            onPressed: pickImage,
                            icon: const Icon(Icons.photo),
                            label: const Text('사진 선택'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: pickVideo,
                            icon: const Icon(Icons.videocam),
                            label: const Text('동영상 선택'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    
                    // 선택된 이미지 미리보기
                    ValueListenableBuilder<File?>(
                      valueListenable: selectedImage,
                      builder: (context, image, _) {
                        if (image == null) return const SizedBox.shrink();
                        
                        return Stack(
                          children: [
                            Container(
                              height: 200,
                              width: double.infinity,
                              margin: const EdgeInsets.only(bottom: 8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                image: DecorationImage(
                                  image: FileImage(image),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Positioned(
                              top: 8,
                              right: 8,
                              child: IconButton(
                                onPressed: () => selectedImage.value = null,
                                icon: const Icon(Icons.close),
                                style: IconButton.styleFrom(
                                  backgroundColor: Colors.black54,
                                  foregroundColor: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                    
                    // 선택된 비디오 미리보기
                    ValueListenableBuilder<File?>(
                      valueListenable: selectedVideo,
                      builder: (context, video, _) {
                        if (video == null) return const SizedBox.shrink();
                        
                        return Stack(
                          children: [
                            Container(
                              height: 200,
                              width: double.infinity,
                              margin: const EdgeInsets.only(bottom: 8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: Colors.grey[300],
                              ),
                              child: const Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.play_circle_outline, size: 64),
                                    SizedBox(height: 8),
                                    Text('동영상이 선택되었습니다'),
                                  ],
                                ),
                              ),
                            ),
                            Positioned(
                              top: 8,
                              right: 8,
                              child: IconButton(
                                onPressed: () => selectedVideo.value = null,
                                icon: const Icon(Icons.close),
                                style: IconButton.styleFrom(
                                  backgroundColor: Colors.black54,
                                  foregroundColor: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            
            // 내용 입력 섹션
            Card(
              margin: const EdgeInsets.only(bottom: 16),
              child: Padding(
                padding: const EdgeInsets.all(16),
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
                      decoration: const InputDecoration(
                        hintText: '게시물 내용을 입력하세요...',
                        border: OutlineInputBorder(),
                      ),
                      maxLines: 5,
                    ),
                  ],
                ),
              ),
            ),
            
            // 태그 입력 섹션
            Card(
              margin: const EdgeInsets.only(bottom: 16),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '태그',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: tagsController,
                      decoration: const InputDecoration(
                        hintText: '쉼표로 구분하여 입력 (예: 운동,헬스,1RM)',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            // 폼 체크 요청 옵션
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '폼 체크 요청',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ValueListenableBuilder<bool>(
                      valueListenable: isFormCheckEnabled,
                      builder: (context, enabled, _) {
                        return SwitchListTile(
                          title: const Text('폼 체크 투표 활성화'),
                          subtitle: const Text('다른 사용자들에게 운동 폼 평가를 요청합니다'),
                          value: enabled,
                          onChanged: (value) => isFormCheckEnabled.value = value,
                        );
                      },
                    ),
                    const Divider(),
                    const Text(
                      '폼 체크 요청 시 다른 사용자들이 회원님의 운동 폼을 평가할 수 있습니다.\n'
                      '• 랩(Rep): 좋은 폼\n'
                      '• 노랩(No Rep): 개선이 필요한 폼',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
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

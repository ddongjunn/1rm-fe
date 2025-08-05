import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/config/app_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../providers/auth_provider.dart';
import '../widgets/auth_button.dart';
import '../widgets/auth_text_field.dart';

class LoginScreen extends HookConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();
    final isLoading = useState(false);
    final isPasswordVisible = useState(false);
    final formKey = useMemoized(() => GlobalKey<FormState>());

    // 로그인 상태 관리
    final authState = ref.watch(authProvider);
    
    // 로그인 상태가 변경되면 홈 화면으로 이동
    useEffect(() {
      if (authState.user != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          context.go(AppRoutes.home);
        });
      }
      return null;
    }, [authState.user]);

    // 이메일 로그인 함수
    void handleEmailLogin() async {
      if (!formKey.currentState!.validate()) return;
      
      isLoading.value = true;
      
      try {
        // 로그인 로직 구현
        await ref.read(authProvider.notifier).signInWithEmail(
          emailController.text,
          passwordController.text,
        );
        
        // 로그인 성공 시 useEffect에서 홈 화면으로 이동
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: SelectableText.rich(
                TextSpan(
                  text: '로그인에 실패했습니다: $e',
                  style: const TextStyle(color: Colors.white),
                ),
                style: const TextStyle(color: Colors.white),
              ),
              backgroundColor: AppTheme.errorColor,
            ),
          );
        }
      } finally {
        isLoading.value = false;
      }
    }

    // 구글 로그인 함수
    void handleGoogleLogin() async {
      isLoading.value = true;
      
      try {
        // 구글 로그인 로직 구현
        await ref.read(authProvider.notifier).signInWithGoogle();
        
        // 로그인 성공 시 useEffect에서 홈 화면으로 이동
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: SelectableText.rich(
                TextSpan(
                  text: '구글 로그인에 실패했습니다: $e',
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
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Form(
              key: formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // 로고 및 앱 이름
                  const Icon(
                    Icons.fitness_center,
                    size: 80,
                    color: AppTheme.primaryColor,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    '1RM',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryColor,
                    ),
                  ),
                  const SizedBox(height: 48),
                  
                  // 이메일 입력 필드
                  AuthTextField(
                    controller: emailController,
                    hintText: '이메일',
                    prefixIcon: Icons.email,
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return '이메일을 입력해주세요';
                      }
                      if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                        return '올바른 이메일 형식이 아닙니다';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  
                  // 비밀번호 입력 필드
                  AuthTextField(
                    controller: passwordController,
                    hintText: '비밀번호',
                    prefixIcon: Icons.lock,
                    obscureText: !isPasswordVisible.value,
                    suffixIcon: IconButton(
                      icon: Icon(
                        isPasswordVisible.value ? Icons.visibility_off : Icons.visibility,
                      ),
                      onPressed: () => isPasswordVisible.value = !isPasswordVisible.value,
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return '비밀번호를 입력해주세요';
                      }
                      if (value.length < 6) {
                        return '비밀번호는 최소 6자 이상이어야 합니다';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 8),
                  
                  // 비밀번호 찾기 링크
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        // TODO: 비밀번호 찾기 화면으로 이동
                      },
                      child: const Text('비밀번호를 잊으셨나요?'),
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // 로그인 버튼
                  AuthButton(
                    text: '로그인',
                    onPressed: isLoading.value ? null : handleEmailLogin,
                    isLoading: isLoading.value,
                  ),
                  const SizedBox(height: 16),
                  
                  // 구분선
                  const Row(
                    children: [
                      Expanded(child: Divider()),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Text('또는'),
                      ),
                      Expanded(child: Divider()),
                    ],
                  ),
                  const SizedBox(height: 16),
                  
                  // 구글 로그인 버튼
                  AuthButton(
                    text: '구글로 로그인',
                    onPressed: isLoading.value ? null : handleGoogleLogin,
                    isLoading: isLoading.value,
                    icon: Icons.g_mobiledata,
                    backgroundColor: Colors.white,
                    textColor: Colors.black87,
                  ),
                  const SizedBox(height: 24),
                  
                  // 회원가입 링크
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('계정이 없으신가요?'),
                      TextButton(
                        onPressed: () {
                          // TODO: 회원가입 화면으로 이동
                          context.push('/register');
                        },
                        child: const Text('회원가입'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

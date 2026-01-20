import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:widgetbook_pod/components/ui/app_primary_button.dart' show AppPrimaryButton;
import 'package:widgetbook_pod/components/ui/app_svg.dart' show AppSvg;
import 'package:widgetbook_pod/components/ui/app_text_widget.dart' show AppTextWidget;
import 'package:widgetbook_pod/feature/provider/login_provider.dart';


class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final state = ref.read(loginNotifierProvider);
   // ref.read(loginNotifierProvider.notifier);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),



              const SizedBox(height: 24),

              const AppTextWidget(
                'Welcome Back',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const AppTextWidget(
                'Login to continue',
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 32),

              TextField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                ),
              ),

              const SizedBox(height: 16),

              TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Password',
                ),
              ),

              const SizedBox(height: 32),

              AppPrimaryButton(
                title: 'Login',
                isLoading: state.isLoading,
                onPressed: () {
                  ref.read(loginNotifierProvider.notifier).login(
                    email: _emailController.text,
                    password: _passwordController.text,
                  );
                },
              ),

              const Spacer(),

              Center(
                child: AppTextWidget(
                  '© 2026 Your Company',
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: Colors.grey),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

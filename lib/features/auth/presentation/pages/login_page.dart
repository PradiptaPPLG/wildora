import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../../../shared/widgets/secondary_button.dart';
import '../../../../shared/widgets/app_text_field.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_typography.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.large),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Welcome Back',
                style: AppTypography.headlineLarge,
              ),
              const SizedBox(height: AppSpacing.small),
              Text(
                'Log in to continue your wildlife journey',
                style: AppTypography.bodyLarge,
              ),
              const SizedBox(height: AppSpacing.xxxLarge),
              const AppTextField(
                label: 'Email',
                hint: 'enter your email',
                prefixIcon: Icons.email_outlined,
              ),
              const SizedBox(height: AppSpacing.medium),
              const AppTextField(
                label: 'Password',
                hint: 'enter your password',
                prefixIcon: Icons.lock_outline,
                obscureText: true,
              ),
              const SizedBox(height: AppSpacing.xLarge),
              PrimaryButton(
                text: 'Login',
                onPressed: () => context.go('/animal-dex'),
              ),
              const SizedBox(height: AppSpacing.medium),
              SecondaryButton(
                text: 'Register',
                onPressed: () => context.push('/register'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

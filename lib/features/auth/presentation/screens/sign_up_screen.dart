import 'dart:ui';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/auth_validators.dart';
import '../../../../shared/widgets/custom_button.dart';
import '../../../../shared/widgets/custom_text_field.dart';
import '../widgets/auth_widgets.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _nameFocusNode = FocusNode();
  final _emailFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();
  final _confirmPasswordFocusNode = FocusNode();
  bool _isLoading = false;
  bool _agreedToTerms = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _nameFocusNode.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    _confirmPasswordFocusNode.dispose();
    super.dispose();
  }

  Future<void> _handleSignUp() async {
    if (!_formKey.currentState!.validate()) return;
    if (!_agreedToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please agree to the Terms & Privacy Policy'),
          backgroundColor: AppColors.textError,
        ),
      );
      return;
    }
    setState(() => _isLoading = true);
    // TODO: wire up registration logic
    await Future<void>.delayed(const Duration(seconds: 2));
    setState(() => _isLoading = false);
  }

  String? _validateName(String? value) => AuthValidators.validateName(value);

  String? _validateEmail(String? value) => AuthValidators.validateEmail(value);

  String? _validatePassword(String? value) =>
      AuthValidators.validatePassword(value);

  String? _validateConfirmPassword(String? value) =>
      AuthValidators.validateConfirmPassword(value, _passwordController.text);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // ── Background gradient ──────────────────────────────────────────
          _BackgroundGradient(),

          // ── Decorative blurred orbs ──────────────────────────────────────
          const _BackgroundOrbs(),

          // ── Content ─────────────────────────────────────────────────────
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),

                  // Back button
                  _BackButton(),

                  const SizedBox(height: 24),

                  // Heading
                  Text('Create Account', style: AppTextStyles.displayLarge),
                  const SizedBox(height: 8),
                  Text(
                    'Start your AI-powered fitness journey today',
                    style: AppTextStyles.bodyMedium,
                  ),

                  const SizedBox(height: 32),

                  // ── Form card ─────────────────────────────────────────
                  _GlassCard(
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Full name
                          CustomTextField(
                            controller: _nameController,
                            focusNode: _nameFocusNode,
                            hintText: 'Full name',
                            prefixIcon: Icons.person_outline_rounded,
                            keyboardType: TextInputType.name,
                            textInputAction: TextInputAction.next,
                            validator: _validateName,
                            onFieldSubmitted: (_) => FocusScope.of(
                              context,
                            ).requestFocus(_emailFocusNode),
                          ),

                          const SizedBox(height: 16),

                          // Email
                          CustomTextField(
                            controller: _emailController,
                            focusNode: _emailFocusNode,
                            hintText: 'Email address',
                            prefixIcon: Icons.email_outlined,
                            keyboardType: TextInputType.emailAddress,
                            textInputAction: TextInputAction.next,
                            validator: _validateEmail,
                            onFieldSubmitted: (_) => FocusScope.of(
                              context,
                            ).requestFocus(_passwordFocusNode),
                          ),

                          const SizedBox(height: 16),

                          // Password
                          CustomTextField(
                            controller: _passwordController,
                            focusNode: _passwordFocusNode,
                            hintText: 'Password',
                            prefixIcon: Icons.lock_outline,
                            isPassword: true,
                            textInputAction: TextInputAction.next,
                            validator: _validatePassword,
                            onFieldSubmitted: (_) => FocusScope.of(
                              context,
                            ).requestFocus(_confirmPasswordFocusNode),
                          ),

                          const SizedBox(height: 16),

                          // Confirm password
                          CustomTextField(
                            controller: _confirmPasswordController,
                            focusNode: _confirmPasswordFocusNode,
                            hintText: 'Confirm password',
                            prefixIcon: Icons.lock_outline,
                            isPassword: true,
                            textInputAction: TextInputAction.done,
                            validator: _validateConfirmPassword,
                            onFieldSubmitted: (_) => _handleSignUp(),
                          ),

                          const SizedBox(height: 20),

                          // Terms checkbox
                          _TermsCheckbox(
                            value: _agreedToTerms,
                            onChanged: (value) {
                              setState(() => _agreedToTerms = value ?? false);
                            },
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Sign Up button
                  CustomButton(
                    label: 'Create Account',
                    onPressed: _handleSignUp,
                    isLoading: _isLoading,
                    enabled: _agreedToTerms,
                  ),

                  const SizedBox(height: 28),

                  // Divider
                  const OrDivider(),

                  const SizedBox(height: 20),

                  // Social logins
                  SocialLoginIconRow(
                    onGooglePressed: () {
                      // TODO: Google sign-up
                    },
                    onApplePressed: () {
                      // TODO: Apple sign-up
                    },
                  ),

                  const SizedBox(height: 40),

                  // Sign In redirect
                  _SignInPrompt(),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Private helper widgets
// ─────────────────────────────────────────────────────────────────────────────

class _BackgroundGradient extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: AppColors.backgroundGradient,
          stops: [0.0, 0.5, 1.0],
        ),
      ),
    );
  }
}

class _BackgroundOrbs extends StatelessWidget {
  const _BackgroundOrbs();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: -60,
          left: -80,
          child: _Orb(
            size: 260,
            color: AppColors.accentGreen.withAlpha(20),
          ),
        ),
        Positioned(
          bottom: 80,
          right: -60,
          child: _Orb(
            size: 220,
            color: const Color(0xFF1DE9B6).withAlpha(15),
          ),
        ),
      ],
    );
  }
}

class _Orb extends StatelessWidget {
  const _Orb({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [color, Colors.transparent],
        ),
      ),
    );
  }
}

class _BackButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).pop(),
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: AppColors.glassBackground,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.glassBorder),
        ),
        child: const Icon(
          Icons.arrow_back_ios_new_rounded,
          color: AppColors.textPrimary,
          size: 18,
        ),
      ),
    );
  }
}

class _GlassCard extends StatelessWidget {
  const _GlassCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.glassSurface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.glassBorder, width: 1),
          ),
          child: child,
        ),
      ),
    );
  }
}

class _TermsCheckbox extends StatelessWidget {
  const _TermsCheckbox({required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 24,
          height: 24,
          child: Checkbox(value: value, onChanged: onChanged),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: AppTextStyles.bodySmall,
              children: [
                const TextSpan(text: 'I agree to the '),
                TextSpan(
                  text: 'Terms of Service',
                  style: AppTextStyles.link.copyWith(fontSize: 12),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      // TODO: open Terms of Service
                    },
                ),
                const TextSpan(text: ' and '),
                TextSpan(
                  text: 'Privacy Policy',
                  style: AppTextStyles.link.copyWith(fontSize: 12),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      // TODO: open Privacy Policy
                    },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _SignInPrompt extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Already have an account? ', style: AppTextStyles.bodyMedium),
          GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: Text('Sign In', style: AppTextStyles.link),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../widgets/social_login_button.dart';
import 'home_screen.dart';

/// Social Sign Up Screen
/// 
/// A beautiful social authentication screen that matches the Fluence Cashback design
/// with various social media and phone sign-up options.
class SocialSignUpScreen extends StatelessWidget {
  const SocialSignUpScreen({
    super.key,
    required this.userType,
  });

  final String userType; // "User" or "Merchant"

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(
            Icons.arrow_back,
            color: AppColors.grey700,
          ),
        ),
        title: Text(
          'Sign Up',
          style: AppTextStyles.h5.copyWith(
            color: AppColors.grey800,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          child: Column(
            children: [
              // Top spacing
              SizedBox(height: screenSize.height * 0.04),
              
              // Social sign up options
              Expanded(
                child: Column(
                  children: [
                    // Google sign up
                    SocialLoginButton(
                      text: 'Continue with Google',
                      socialPlatform: SocialPlatform.google,
                      onPressed: () => _handleGoogleSignUp(context),
                    ),
                    
                    const SizedBox(height: AppSpacing.md),
                    
                    // Facebook sign up
                    SocialLoginButton(
                      text: 'Continue with Facebook',
                      socialPlatform: SocialPlatform.facebook,
                      onPressed: () => _handleFacebookSignUp(context),
                    ),
                    
                    const SizedBox(height: AppSpacing.md),
                    
                    // TikTok sign up
                    SocialLoginButton(
                      text: 'Continue with TikTok',
                      socialPlatform: SocialPlatform.tiktok,
                      onPressed: () => _handleTikTokSignUp(context),
                    ),
                    
                    const SizedBox(height: AppSpacing.md),
                    
                    // Instagram sign up
                    SocialLoginButton(
                      text: 'Continue with Instagram',
                      socialPlatform: SocialPlatform.instagram,
                      onPressed: () => _handleInstagramSignUp(context),
                    ),
                    
                    const SizedBox(height: AppSpacing.md),
                    
                    // Phone sign up (highlighted)
                    SocialLoginButton(
                      text: 'Continue with Phone',
                      socialPlatform: SocialPlatform.phone,
                      onPressed: () => _handlePhoneSignUp(context),
                    ),
                  ],
                ),
              ),
              
              // Bottom section with terms and privacy
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.xl),
                child: _buildTermsAndPrivacy(context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTermsAndPrivacy(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        style: AppTextStyles.bodySmall.copyWith(
          color: AppColors.grey600,
          height: 1.5,
        ),
        children: [
          const TextSpan(
            text: 'By continuing, you agree to our ',
          ),
          TextSpan(
            text: 'Terms of Service',
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.primaryGold,
              fontWeight: FontWeight.w600,
              decoration: TextDecoration.underline,
            ),
            recognizer: TapGestureRecognizer()
              ..onTap = () => _handleTermsOfService(context),
          ),
          const TextSpan(
            text: ' and\n',
          ),
          TextSpan(
            text: 'Privacy Policy',
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.primaryGold,
              fontWeight: FontWeight.w600,
              decoration: TextDecoration.underline,
            ),
            recognizer: TapGestureRecognizer()
              ..onTap = () => _handlePrivacyPolicy(context),
          ),
        ],
      ),
    );
  }

  // Social sign up handlers
  void _handleGoogleSignUp(BuildContext context) {
    // Navigate directly to home screen after Google signup
    Navigator.of(context).pushAndRemoveUntil(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const HomeScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 300),
      ),
      (route) => false,
    );
  }

  void _handleFacebookSignUp(BuildContext context) {
    _showSignUpSuccess(context, 'Facebook');
  }

  void _handleTikTokSignUp(BuildContext context) {
    _showSignUpSuccess(context, 'TikTok');
  }

  void _handleInstagramSignUp(BuildContext context) {
    _showSignUpSuccess(context, 'Instagram');
  }

  void _handlePhoneSignUp(BuildContext context) {
    _showSignUpSuccess(context, 'Phone');
  }

  void _handleTermsOfService(BuildContext context) {
    _showComingSoon(context, 'Terms of Service');
  }

  void _handlePrivacyPolicy(BuildContext context) {
    _showComingSoon(context, 'Privacy Policy');
  }

  void _showSignUpSuccess(BuildContext context, String platform) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$platform sign up for $userType - Coming Soon!'),
        backgroundColor: AppColors.primaryGold,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppBorderRadius.sm),
        ),
        action: SnackBarAction(
          label: 'Continue',
          textColor: AppColors.white,
          onPressed: () {
            // Navigate to home screen for demo
            Navigator.of(context).pushAndRemoveUntil(
              PageRouteBuilder(
                pageBuilder: (context, animation, secondaryAnimation) =>
                    const HomeScreen(),
                transitionsBuilder: (context, animation, secondaryAnimation, child) {
                  return FadeTransition(
                    opacity: animation,
                    child: child,
                  );
                },
                transitionDuration: const Duration(milliseconds: 300),
              ),
              (route) => false,
            );
          },
        ),
      ),
    );
  }

  void _showComingSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature - Coming Soon!'),
        backgroundColor: AppColors.info,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppBorderRadius.sm),
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import 'social_signup_screen.dart';
import 'home_screen.dart';

/// App Border Radius Constants (temporary)
class AppRadius {
  static const double md = 12.0;
}

/// Sign Up Screen
/// 
/// A beautiful sign up screen that matches the Fluence Cashback design
/// with user/merchant selection and guest browsing option.
class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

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
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
        child: Column(
          children: [
            // Top spacing
            SizedBox(height: screenSize.height * 0.12),
            
            // Sign up as User button
            _buildSignUpButton(
              context,
              'Sign up as User',
              () => _handleUserSignUp(context),
              isActive: false,
            ),
            
            const SizedBox(height: AppSpacing.lg),
            
            // Sign up as Merchant button
            _buildSignUpButton(
              context,
              'Sign up as Merchant',
              () => _handleMerchantSignUp(context),
              isActive: false,
            ),
            
            const SizedBox(height: AppSpacing.xxl),
            
            // Divider with "Or" text
            _buildDividerWithText(),
            
            const SizedBox(height: AppSpacing.xxl),
            
            // Browse as guest button
            TextButton(
              onPressed: () => _handleGuestBrowse(context),
              style: TextButton.styleFrom(
                backgroundColor: Colors.transparent,
                foregroundColor: AppColors.primaryGold,
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
              ),
              child: Text(
                'Browse as Guest',
                style: AppTextStyles.bodyLarge.copyWith(
                  color: AppColors.primaryGold,
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                ),
              ),
            ),
            
            // Spacer to push footer to bottom
            const Spacer(),
            
            // Bottom section with terms and privacy
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xl),
              child: _buildTermsAndPrivacy(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSignUpButton(
    BuildContext context,
    String text,
    VoidCallback onPressed, {
    bool isActive = false,
  }) {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(
          color: AppColors.grey300,
          width: 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(AppRadius.md),
          child: Center(
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: text.contains('User') ? 'Sign up as ' : 'Sign up as ',
                    style: AppTextStyles.bodyLarge.copyWith(
                      color: AppColors.grey800,
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                    ),
                  ),
                  TextSpan(
                    text: text.contains('User') ? 'User' : 'Merchant',
                    style: AppTextStyles.bodyLarge.copyWith(
                      color: AppColors.primaryGold,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextButton(BuildContext context, String text, VoidCallback onPressed) {
    return Container(
      width: double.infinity,
      height: 56,
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: AppColors.grey600,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
        ),
        child: Text(
          text,
          style: AppTextStyles.bodyLarge.copyWith(
            color: AppColors.grey600,
            fontWeight: FontWeight.w500,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  Widget _buildDividerWithText() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 1,
            color: AppColors.grey300,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: Text(
            'Or',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.grey500,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Expanded(
          child: Container(
            height: 1,
            color: AppColors.grey300,
          ),
        ),
      ],
    );
  }

  Widget _buildTermsAndPrivacy(BuildContext context) {
    return Column(
      children: [
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.grey500,
              fontSize: 12,
              height: 1.4,
            ),
            children: [
              const TextSpan(text: 'By continuing, you agree to our '),
              TextSpan(
                text: 'Terms of Service',
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.primaryGold,
                  fontSize: 12,
                  decoration: TextDecoration.underline,
                ),
                recognizer: TapGestureRecognizer()
                  ..onTap = () => _handleTermsOfService(context),
              ),
              const TextSpan(text: ' and '),
              TextSpan(
                text: 'Privacy Policy',
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.primaryGold,
                  fontSize: 12,
                  decoration: TextDecoration.underline,
                ),
                recognizer: TapGestureRecognizer()
                  ..onTap = () => _handlePrivacyPolicy(context),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _handleUserSignUp(BuildContext context) {
    // Navigate to social sign up flow for User
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const SocialSignUpScreen(userType: 'User'),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(1.0, 0.0),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 300),
      ),
    );
  }

  void _handleMerchantSignUp(BuildContext context) {
    // Navigate to social sign up flow for Merchant
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const SocialSignUpScreen(userType: 'Merchant'),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(1.0, 0.0),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 300),
      ),
    );
  }

  void _handleGuestBrowse(BuildContext context) {
    // Navigate to home screen as guest
    Navigator.of(context).pushReplacement(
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
    );
  }

  void _handleTermsOfService(BuildContext context) {
    _showComingSoon(context, 'Terms of Service');
  }

  void _handlePrivacyPolicy(BuildContext context) {
    _showComingSoon(context, 'Privacy Policy');
  }

  void _showComingSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature - Coming Soon!'),
        backgroundColor: AppColors.primaryGold,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppBorderRadius.sm),
        ),
      ),
    );
  }
}
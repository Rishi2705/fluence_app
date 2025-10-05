import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';

/// Social Login Button Widget
/// 
/// A specialized button widget for social media authentication
/// with proper branding colors and icons.
class SocialLoginButton extends StatelessWidget {
  const SocialLoginButton({
    super.key,
    required this.text,
    required this.onPressed,
    required this.socialPlatform,
    this.width,
    this.height = 56.0,
  });

  final String text;
  final VoidCallback onPressed;
  final SocialPlatform socialPlatform;
  final double? width;
  final double height;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final buttonWidth = width ?? screenWidth - (AppSpacing.lg * 2);
    final config = _getPlatformConfig();

    return SizedBox(
      width: buttonWidth,
      height: height,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: config.backgroundColor,
          foregroundColor: config.textColor,
          elevation: config.isHighlighted ? 2 : 0,
          shadowColor: config.isHighlighted 
              ? config.backgroundColor.withOpacity(0.3) 
              : Colors.transparent,
          padding: const EdgeInsets.symmetric(
            vertical: AppSpacing.md,
            horizontal: AppSpacing.lg,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppBorderRadius.sm),
            side: config.isHighlighted || config.backgroundColor != AppColors.white
                ? BorderSide.none 
                : const BorderSide(
                    color: AppColors.grey300,
                    width: 1,
                  ),
          ),
        ),
        icon: Icon(
          config.icon,
          size: 20,
          color: config.textColor,
        ),
        label: Text(
          text,
          style: AppTextStyles.buttonMedium.copyWith(
            color: config.textColor,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  _SocialPlatformConfig _getPlatformConfig() {
    switch (socialPlatform) {
      case SocialPlatform.google:
        return const _SocialPlatformConfig(
          backgroundColor: AppColors.white,
          textColor: AppColors.grey700,
          icon: Icons.g_mobiledata,
          isHighlighted: false,
        );
      case SocialPlatform.facebook:
        return const _SocialPlatformConfig(
          backgroundColor: AppColors.facebookBlue,
          textColor: AppColors.white,
          icon: Icons.facebook,
          isHighlighted: false,
        );
      case SocialPlatform.tiktok:
        return const _SocialPlatformConfig(
          backgroundColor: AppColors.tiktokBlack,
          textColor: AppColors.white,
          icon: Icons.music_note,
          isHighlighted: false,
        );
      case SocialPlatform.instagram:
        return const _SocialPlatformConfig(
          backgroundColor: AppColors.instagramPink,
          textColor: AppColors.white,
          icon: Icons.camera_alt,
          isHighlighted: false,
        );
      case SocialPlatform.phone:
        return const _SocialPlatformConfig(
          backgroundColor: AppColors.primaryGold,
          textColor: AppColors.white,
          icon: Icons.phone,
          isHighlighted: true,
        );
    }
  }
}

/// Social Platform Enum
enum SocialPlatform {
  google,
  facebook,
  tiktok,
  instagram,
  phone,
}

/// Platform Configuration Class
class _SocialPlatformConfig {
  const _SocialPlatformConfig({
    required this.backgroundColor,
    required this.textColor,
    required this.icon,
    required this.isHighlighted,
  });

  final Color backgroundColor;
  final Color textColor;
  final IconData icon;
  final bool isHighlighted;
}
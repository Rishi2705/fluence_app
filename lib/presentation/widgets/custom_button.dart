import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';

/// Custom Sign Up Button
/// 
/// A reusable button widget that matches the Fluence Cashback design
/// with different styles for various button types.
class CustomSignUpButton extends StatelessWidget {
  const CustomSignUpButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isGolden = true,
    this.isOutlined = false,
    this.isTextButton = false,
    this.width,
    this.height = 56.0,
  });

  final String text;
  final VoidCallback onPressed;
  final bool isGolden;
  final bool isOutlined;
  final bool isTextButton;
  final double? width;
  final double height;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final buttonWidth = width ?? screenWidth - (AppSpacing.lg * 2);

    if (isTextButton) {
      return SizedBox(
        width: buttonWidth,
        height: height,
        child: TextButton(
          onPressed: onPressed,
          style: TextButton.styleFrom(
            foregroundColor: AppColors.primaryGold,
            padding: const EdgeInsets.symmetric(
              vertical: AppSpacing.md,
              horizontal: AppSpacing.lg,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppBorderRadius.sm),
            ),
          ),
          child: Text(
            text,
            style: AppTextStyles.buttonMedium.copyWith(
              color: AppColors.primaryGold,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      );
    }

    if (isOutlined) {
      return SizedBox(
        width: buttonWidth,
        height: height,
        child: OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.primaryGold,
            side: const BorderSide(
              color: AppColors.primaryGold,
              width: 1.5,
            ),
            padding: const EdgeInsets.symmetric(
              vertical: AppSpacing.md,
              horizontal: AppSpacing.lg,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppBorderRadius.sm),
            ),
            backgroundColor: Colors.transparent,
          ),
          child: Text(
            text,
            style: AppTextStyles.buttonMedium.copyWith(
              color: AppColors.primaryGold,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      );
    }

    // Default elevated button
    return SizedBox(
      width: buttonWidth,
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: isGolden ? AppColors.primaryGold : AppColors.grey100,
          foregroundColor: isGolden ? AppColors.white : AppColors.grey700,
          elevation: 0,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(
            vertical: AppSpacing.md,
            horizontal: AppSpacing.lg,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppBorderRadius.sm),
          ),
        ),
        child: Text(
          text,
          style: AppTextStyles.buttonMedium.copyWith(
            color: isGolden ? AppColors.white : AppColors.grey700,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

/// Custom App Bar
/// 
/// A reusable app bar that matches the design with proper styling.
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    required this.title,
    this.showBackButton = true,
    this.onBackPressed,
    this.actions,
  });

  final String title;
  final bool showBackButton;
  final VoidCallback? onBackPressed;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: showBackButton
          ? IconButton(
              onPressed: onBackPressed ?? () => Navigator.of(context).pop(),
              icon: const Icon(
                Icons.arrow_back,
                color: AppColors.grey700,
              ),
            )
          : null,
      title: Text(
        title,
        style: AppTextStyles.h5.copyWith(
          color: AppColors.grey800,
          fontWeight: FontWeight.w600,
        ),
      ),
      centerTitle: true,
      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

/// Custom Divider with Text
/// 
/// A divider with centered text, commonly used in sign-up flows.
class CustomDividerWithText extends StatelessWidget {
  const CustomDividerWithText({
    super.key,
    required this.text,
    this.color = AppColors.grey300,
    this.textColor = AppColors.grey600,
  });

  final String text;
  final Color color;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Divider(
            color: color,
            thickness: 1,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
          ),
          child: Text(
            text,
            style: AppTextStyles.bodyMedium.copyWith(
              color: textColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Expanded(
          child: Divider(
            color: color,
            thickness: 1,
          ),
        ),
      ],
    );
  }
}

/// Custom Rich Text for Terms and Conditions
/// 
/// A reusable widget for displaying terms and privacy policy links.
class TermsAndPrivacyText extends StatelessWidget {
  const TermsAndPrivacyText({
    super.key,
    required this.onTermsTap,
    required this.onPrivacyTap,
  });

  final VoidCallback onTermsTap;
  final VoidCallback onPrivacyTap;

  @override
  Widget build(BuildContext context) {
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
          WidgetSpan(
            child: GestureDetector(
              onTap: onTermsTap,
              child: Text(
                'Terms of Service',
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.primaryGold,
                  fontWeight: FontWeight.w600,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ),
          const TextSpan(
            text: ' and\n',
          ),
          WidgetSpan(
            child: GestureDetector(
              onTap: onPrivacyTap,
              child: Text(
                'Privacy Policy',
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.primaryGold,
                  fontWeight: FontWeight.w600,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
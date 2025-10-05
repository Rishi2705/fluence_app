import 'package:flutter/material.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';

/// Custom Counter Display Widget
/// 
/// A reusable widget that displays a counter value with customizable styling.
/// This demonstrates how to create reusable UI components in the BLoC architecture.
class CounterDisplay extends StatelessWidget {
  const CounterDisplay({
    super.key,
    required this.value,
    this.label = 'Counter',
    this.isLoading = false,
    this.backgroundColor,
    this.textColor,
    this.size = CounterDisplaySize.medium,
    this.showLabel = true,
  });

  final int value;
  final String label;
  final bool isLoading;
  final Color? backgroundColor;
  final Color? textColor;
  final CounterDisplaySize size;
  final bool showLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    // Get size-specific properties
    final sizeConfig = _getSizeConfig();
    
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showLabel) ...[
          Text(
            label,
            style: sizeConfig.labelStyle.copyWith(
              color: textColor ?? theme.colorScheme.onBackground,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: sizeConfig.spacing),
        ],
        Container(
          width: sizeConfig.containerSize,
          height: sizeConfig.containerSize,
          decoration: BoxDecoration(
            color: backgroundColor ?? theme.colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(sizeConfig.borderRadius),
            boxShadow: [
              BoxShadow(
                color: theme.shadowColor.withOpacity(0.1),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Center(
            child: isLoading
                ? CircularProgressIndicator(
                    color: textColor ?? theme.colorScheme.onPrimaryContainer,
                    strokeWidth: sizeConfig.progressIndicatorWidth,
                  )
                : Text(
                    '$value',
                    style: sizeConfig.valueStyle.copyWith(
                      color: textColor ?? theme.colorScheme.onPrimaryContainer,
                    ),
                  ),
          ),
        ),
      ],
    );
  }

  _CounterDisplaySizeConfig _getSizeConfig() {
    switch (size) {
      case CounterDisplaySize.small:
        return const _CounterDisplaySizeConfig(
          containerSize: 60,
          borderRadius: AppBorderRadius.sm,
          spacing: AppSpacing.xs,
          valueStyle: AppTextStyles.h6,
          labelStyle: AppTextStyles.labelSmall,
          progressIndicatorWidth: 2.0,
        );
      case CounterDisplaySize.medium:
        return const _CounterDisplaySizeConfig(
          containerSize: 80,
          borderRadius: AppBorderRadius.md,
          spacing: AppSpacing.sm,
          valueStyle: AppTextStyles.h4,
          labelStyle: AppTextStyles.labelMedium,
          progressIndicatorWidth: 3.0,
        );
      case CounterDisplaySize.large:
        return const _CounterDisplaySizeConfig(
          containerSize: 120,
          borderRadius: AppBorderRadius.lg,
          spacing: AppSpacing.md,
          valueStyle: AppTextStyles.h2,
          labelStyle: AppTextStyles.labelLarge,
          progressIndicatorWidth: 4.0,
        );
    }
  }
}

/// Counter Display Sizes
enum CounterDisplaySize { small, medium, large }

/// Internal configuration class for different sizes
class _CounterDisplaySizeConfig {
  const _CounterDisplaySizeConfig({
    required this.containerSize,
    required this.borderRadius,
    required this.spacing,
    required this.valueStyle,
    required this.labelStyle,
    required this.progressIndicatorWidth,
  });

  final double containerSize;
  final double borderRadius;
  final double spacing;
  final TextStyle valueStyle;
  final TextStyle labelStyle;
  final double progressIndicatorWidth;
}

/// Custom Action Button Widget
/// 
/// A reusable button widget with consistent styling across the app.
class ActionButton extends StatelessWidget {
  const ActionButton({
    super.key,
    required this.onPressed,
    required this.icon,
    required this.label,
    this.type = ActionButtonType.primary,
    this.size = ActionButtonSize.medium,
    this.isLoading = false,
  });

  final VoidCallback? onPressed;
  final IconData icon;
  final String label;
  final ActionButtonType type;
  final ActionButtonSize size;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final sizeConfig = _getSizeConfig();
    
    Widget button;
    
    switch (type) {
      case ActionButtonType.primary:
        button = ElevatedButton.icon(
          onPressed: isLoading ? null : onPressed,
          icon: isLoading 
              ? SizedBox(
                  width: sizeConfig.iconSize,
                  height: sizeConfig.iconSize,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: theme.colorScheme.onPrimary,
                  ),
                )
              : Icon(icon, size: sizeConfig.iconSize),
          label: Text(
            label,
            style: sizeConfig.textStyle,
          ),
        );
        break;
      case ActionButtonType.secondary:
        button = OutlinedButton.icon(
          onPressed: isLoading ? null : onPressed,
          icon: isLoading 
              ? SizedBox(
                  width: sizeConfig.iconSize,
                  height: sizeConfig.iconSize,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: theme.colorScheme.primary,
                  ),
                )
              : Icon(icon, size: sizeConfig.iconSize),
          label: Text(
            label,
            style: sizeConfig.textStyle,
          ),
        );
        break;
      case ActionButtonType.text:
        button = TextButton.icon(
          onPressed: isLoading ? null : onPressed,
          icon: isLoading 
              ? SizedBox(
                  width: sizeConfig.iconSize,
                  height: sizeConfig.iconSize,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: theme.colorScheme.primary,
                  ),
                )
              : Icon(icon, size: sizeConfig.iconSize),
          label: Text(
            label,
            style: sizeConfig.textStyle,
          ),
        );
        break;
    }

    return button;
  }

  _ActionButtonSizeConfig _getSizeConfig() {
    switch (size) {
      case ActionButtonSize.small:
        return const _ActionButtonSizeConfig(
          iconSize: AppIconSizes.sm,
          textStyle: AppTextStyles.buttonSmall,
        );
      case ActionButtonSize.medium:
        return const _ActionButtonSizeConfig(
          iconSize: AppIconSizes.md,
          textStyle: AppTextStyles.buttonMedium,
        );
      case ActionButtonSize.large:
        return const _ActionButtonSizeConfig(
          iconSize: AppIconSizes.lg,
          textStyle: AppTextStyles.buttonLarge,
        );
    }
  }
}

/// Action Button Types
enum ActionButtonType { primary, secondary, text }

/// Action Button Sizes
enum ActionButtonSize { small, medium, large }

/// Internal configuration for button sizes
class _ActionButtonSizeConfig {
  const _ActionButtonSizeConfig({
    required this.iconSize,
    required this.textStyle,
  });

  final double iconSize;
  final TextStyle textStyle;
}
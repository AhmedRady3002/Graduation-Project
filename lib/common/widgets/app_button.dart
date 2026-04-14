import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:zero_waste/common/utils/build_context_x.dart';
import 'package:zero_waste/common/utils/app_colors.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    required this.label,
    required this.onPressed,
    this.textColor,
    this.isText = false,
    this.color,
    this.icon,
    this.borderRadius = 12,
    this.showEffect = true,
    super.key,
  });

  factory AppButton.icon({
    required String label,
    required Widget icon,
    required VoidCallback? onPressed,
    Color? textColor,
    Color? color,
  }) =>
      AppButton(
        label: label,
        textColor: textColor,
        onPressed: onPressed,
        color: color,
        icon: icon,
        showEffect: false,
      );

  factory AppButton.secondary({
    required String label,
    required VoidCallback? onPressed,
    Color textColor = AppColors.onSecondary,
    double borderRadius = 12,
    Color color = AppColors.secondary,
    Widget? icon,
    bool showEffect = false,
  }) =>
      AppButton(
        label: label,
        onPressed: onPressed,
        borderRadius: borderRadius,
        color: color,
        textColor: textColor,
        icon: icon,
        showEffect: showEffect,
      );

  factory AppButton.text({
    required String label,
    required VoidCallback? onPressed,
    Color? textColor,
    Color? color,
    Widget? icon,
  }) =>
      AppButton(
        label: label,
        onPressed: onPressed,
        isText: true,
        color: color,
        textColor: textColor,
        icon: icon,
        showEffect: false,
      );

  final String label;
  final VoidCallback? onPressed;
  final Color? color;
  final Color? textColor;
  final Widget? icon;
  final bool isText;
  final bool showEffect;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final Widget? icon = this.icon;
    final textWidget = Text(
      label,
      textAlign: TextAlign.center,
      style: isText
          ? context.textTheme.bodyMedium?.copyWith(
              color: onPressed == null
                  ? AppColors.disabled
                  : textColor ?? context.colorScheme.tertiary,
            )
          : context.textTheme.labelMedium?.copyWith(
              color: textColor ?? context.colorScheme.onPrimary,
            ),
    );
    final Widget text = icon == null
        ? textWidget
        : Row(
            children: [
              const SizedBox(width: 10),
              IconTheme(
                data: IconThemeData(
                  color: isText
                      ? (onPressed == null
                          ? AppColors.disabled
                          : color ?? context.colorScheme.primary)
                      : Colors.white,
                ),
                child: icon,
              ),
              Expanded(child: textWidget),
              const SizedBox(width: 36),
            ],
          );
    if (context.theme.platform == TargetPlatform.iOS ||
        context.theme.platform == TargetPlatform.macOS) {
      return Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          
          CupertinoButton(
            padding: EdgeInsets.symmetric(
              vertical: 12,
              horizontal: isText ? 0 : 15,
            ),
            disabledColor: isText ? Colors.transparent : AppColors.disabled,
            color: (isText
                ? Colors.transparent
                : color ?? context.colorScheme.primary),
            borderRadius: BorderRadius.circular(borderRadius),
            onPressed: onPressed,
            child: text,
          ),
        ],
      );
    } else {
      if (isText) {
        return TextButton(
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 5),
          ),
          onPressed: onPressed,
          child: text,
        );
      } else {
        return Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(195, 40),
                elevation: 0.0,
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 15,
                ),
                backgroundColor: onPressed == null
                    ? AppColors.disabled
                    : color ?? context.colorScheme.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(borderRadius),
                ),
              ),
              onPressed: onPressed,
              child: text,
            ),
          ],
        );
      }
    }
  }
}

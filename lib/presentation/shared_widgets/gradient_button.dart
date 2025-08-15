import 'package:flutter/material.dart';

class GradientButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final double? width;
  final double height;
  final List<Color>? colors;
  final double borderRadius;
  final EdgeInsets? padding;
  final TextStyle? textStyle;
  final Widget? icon;
  final bool isOutlined;

  const GradientButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.width,
    this.height = 56,
    this.colors,
    this.borderRadius = 18,
    this.padding,
    this.textStyle,
    this.icon,
    this.isOutlined = false,
  });

  @override
  Widget build(BuildContext context) {
    final defaultColors = colors ?? [
      const Color(0xFF6366F1),
      const Color(0xFF8B5CF6),
    ];

    final defaultTextStyle = textStyle ?? const TextStyle(
      color: Color(0xFFFFFFFF),
      fontSize: 18,
      fontWeight: FontWeight.w600,
    );

    final defaultPadding = padding ?? const EdgeInsets.symmetric(
      horizontal: 24,
      vertical: 5,
    );

    return Container(
      width: width,
      // height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        gradient: isOutlined ? null : LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: defaultColors,
        ),
        border: isOutlined ? Border.all(
          color: defaultColors.first.withValues(alpha: 0.4),
          width: 2,
        ) : null,
        boxShadow: isOutlined ? null : [
          BoxShadow(
            color: defaultColors.first.withValues(alpha: 0.3),
            blurRadius: 20,
            spreadRadius: 0,
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: isOutlined ? const Color(0xFF1E2136).withValues(alpha: 0.8) : Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          padding: defaultPadding,
        ),
        child: isLoading
            ? SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    isOutlined ? defaultColors.first : Colors.white,
                  ),
                ),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[
                    icon!,
                    const SizedBox(width: 12),
                  ],
                  Text(text, style: defaultTextStyle),
                ],
              ),
      ),
    );
  }
}

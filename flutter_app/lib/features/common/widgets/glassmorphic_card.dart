import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:event_hub/config/app_theme.dart';

class GlassmorphicCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final BorderRadius? borderRadius;
  final double? width;
  final double? height;
  final LinearGradient? gradient;
  final VoidCallback? onTap;
  final double blurValue;
  final bool hasBorder;

  const GlassmorphicCard({
    Key? key,
    required this.child,
    this.padding,
    this.borderRadius,
    this.width,
    this.height,
    this.gradient,
    this.onTap,
    this.blurValue = 10,
    this.hasBorder = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final br = borderRadius ?? BorderRadius.circular(16);

    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: br,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blurValue, sigmaY: blurValue),
          child: Container(
            width: width,
            height: height,
            padding: padding ?? const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: gradient ?? LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppTheme.cardBackground.withOpacity(0.15),
                  AppTheme.cardBackground.withOpacity(0.08),
                ],
              ),
              borderRadius: br,
              border: hasBorder
                  ? Border.all(
                      color: Colors.white.withOpacity(0.15),
                      width: 1.5,
                    )
                  : null,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

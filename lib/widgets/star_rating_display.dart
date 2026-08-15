import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';

/// Animated star rating display with glow effects.
class StarRatingDisplay extends StatelessWidget {
  final int stars; // 0-3
  final int maxStars;
  final double size;
  final bool animated;

  const StarRatingDisplay({
    super.key,
    required this.stars,
    this.maxStars = 3,
    this.size = 32,
    this.animated = true,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(maxStars, (index) {
        final isFilled = index < stars;
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: size * 0.08),
          child: animated && isFilled
              ? TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.0, end: 1.0),
                  duration: Duration(milliseconds: 400 + index * 200),
                  curve: Curves.elasticOut,
                  builder: (context, value, child) {
                    return Transform.scale(
                      scale: value,
                      child: child,
                    );
                  },
                  child: _buildStar(isFilled),
                )
              : _buildStar(isFilled),
        );
      }),
    );
  }

  Widget _buildStar(bool isFilled) {
    return Container(
      decoration: isFilled
          ? BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.starFilled.withValues(alpha: 0.6),
                  blurRadius: size * 0.5,
                  spreadRadius: size * 0.05,
                ),
              ],
            )
          : null,
      child: Icon(
        isFilled ? Icons.star_rounded : Icons.star_outline_rounded,
        color: isFilled ? AppColors.starFilled : AppColors.starEmpty,
        size: size,
      ),
    );
  }
}

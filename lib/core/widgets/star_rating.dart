import 'package:flutter/material.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';

class StarRating extends StatelessWidget {
  final double rating;
  final Color starColor;
  final double size;

  const StarRating({
    super.key,
    required this.rating,
    this.starColor = AppColors.yellow,
    this.size = 24,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        if (index < rating.floor()) {
          // Full star
          return Icon(
            Icons.star,
            color: starColor,
            size: size,
          );
        } else if (index == rating.floor() && rating % 1 != 0) {
          // Half star
          return Icon(
            Icons.star_half,
            color: starColor,
            size: size,
          );
        } else {
          // Empty star
          return Icon(
            Icons.star_border,
            color: starColor,
            size: size,
          );
        }
      }),
    );
  }
}

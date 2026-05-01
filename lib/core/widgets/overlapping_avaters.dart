import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OverlappingAvatars extends StatelessWidget {
  final List<String> imageUrls;
  final int maxVisible;
  final double avatarSize;
  final double overlapSpacing;
  final Color borderColor;
  final Color counterBackgroundColor;
  final Color counterTextColor;

  const OverlappingAvatars({
    super.key,
    required this.imageUrls,
    this.maxVisible = 3,
    this.avatarSize = 30,
    this.overlapSpacing = -15,
    this.borderColor = Colors.white,
    this.counterBackgroundColor = Colors.orange,
    this.counterTextColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    final visibleImages = imageUrls.take(maxVisible).toList();
    final extraCount = imageUrls.length - maxVisible;

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Wrap(
        spacing: overlapSpacing.w,
        children: [
          ...visibleImages.map((image) {
            return Container(
              height: avatarSize.r,
              width: avatarSize.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: NetworkImage(image),
                  fit: BoxFit.cover,
                ),
                border: Border.all(
                  color: borderColor,
                  width: 2,
                ),
              ),
            );
          }),
          if (extraCount > 0)
            CircleAvatar(
              backgroundColor: counterBackgroundColor,
              radius: (avatarSize / 2).r,
              child: Text(
                '+$extraCount',
                style: TextStyle(
                  color: counterTextColor,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

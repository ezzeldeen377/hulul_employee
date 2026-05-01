
import 'dart:ui';

import 'package:flutter/material.dart';

class StatusClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.moveTo(0, size.height * 0.49);
    path.quadraticBezierTo(size.width * 0.0425, size.height * 0.11,
        size.width * 0.31, size.height * 0.01);
    path.quadraticBezierTo(size.width * 0.6975, size.height * -0.07,
        size.width * 1.09, size.height * -0.03);
    path.quadraticBezierTo(size.width * 0.8975, size.height * -0.005,
        size.width * 0.86, size.height * 0.11);
    path.quadraticBezierTo(size.width * 0.8625, size.height * 0.3475,
        size.width * 0.71, size.height * 0.4);
    path.quadraticBezierTo(size.width * 0.30125, size.height * 0.4075,
        size.width * 0.165, size.height * 0.41);
    path.quadraticBezierTo(
        size.width * 0.0888, size.height * 0.395, 0, size.height * 0.49);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => true;
}
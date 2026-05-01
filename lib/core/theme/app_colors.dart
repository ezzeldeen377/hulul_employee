import 'package:flutter/material.dart';

class AppColors {
  // Primary colors
  static const Color transparent = Colors.transparent;
  static const Color black = Color(0xFF000000);
  static const Color semiBlack = Color(0xFF2F3434);
  static const Color white = Color(0xFFFFFFFF);
  static const Color orange = Color(0xFFFF5E2C);
  static const Color darkBlack = Color(0xFF1A1A1A);
  static const Color grey = Color(0xFF909090);
  static const Color primaryOrange = Color(0xFFF15929);
  static const Color thinGrey = Color(0xFFEEEEEE);
  static const Color lightGreen = Color(0xFFECF4E5);
  static const Color lighterblue = Color(0xFFE4EEF9);


  static const Color lightGreyBackground = Color(0xFFE1E8FF);
  static const Color deepBlack = Color(0xFF0D0D12);
  static const Color lightGrey = Color(0xFFDFE1E7);
  static const Color lighterGrey = Color(0xFFF4F6F9);
  static const Color purple = Color(0xFF626EFB);
  static const Color lightOrange2 = Color(0xFFFFB35A);
  static const Color deepGreyBlue = Color(0xFF1A2530);
  static const Color deepGrey = Color(0xFFBEBEBE);
  static const Color textGrey = Color(0xFF868686);
  static const Color lightblue = Color(0xFFCBD5E1);
  static const Color lightOrange = Color(0xFFFF845D);
  static const Color deepblue = Color(0xFF475569);
  static const Color asscentOrange = Color(0xFFF69722);
  static const Color navBackground = Color(0xFFFFF9F9);
  static const Color background = Color(0xFFF9F9F9);
  static const Color menuItemBackground = Color(0xFFEE8241);
  static const Color deepBlue = Color(0xFF3F748D);
  static const Color lighterBlue = Color(0xFF159BE1);
  // Gradient colors
  static const Color gradientOrangeLight = Color(0xFFFF8E6A);
  static const Color gradientOrangeDark = Color(0xFFD24927);
  static const Color darkBlue = Color(0xFF0E123E);
  static const Color normalGrey = Color(0xFF828A89);
  static const Color blue = Color(0xFF0014F4);
  static const Color greenSuccess = Color(0xFF05D05D);
  static const Color green= Color(0xFF0EAB61);
  static const Color yellow = Color(0xFFFFC107);
  static const Color lightPink = Color(0xFFFFDDDD);
  static const Color lightPurple = Color(0xFFEEDDFF);
  static const Color lightestGrey = Color(0xFFE4E4E4);
  static const Color lightestBlue = Color(0xFFDDF5FF);
  static const Color lightBlue = Color(0xFF83AAD1);


  // Gradientp
  static const LinearGradient orangeGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0.1, 0.9],
    colors: [gradientOrangeLight, gradientOrangeDark],
  );
  static const LinearGradient greenSuccessGradient = LinearGradient(
    begin: Alignment.bottomLeft,
    end: Alignment.topRight,
    colors: [Color(0xFFC0FFDB), white],
  );
  static const Color lateTasksColor = Color(0xffD14D4D);
  static const LinearGradient lateTasksBackground = LinearGradient(
    colors: [Color(0xffCD4646), Color(0xffE57171), Color(0xffE87777)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    stops: [0, 0.57, 1],
  );
  static const Color workingTaskColor = Color(0xff8E60F4);
  static const LinearGradient workingTasksBackground = LinearGradient(
    colors: [Color(0xff8553F3), Color(0xffA37EF6)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    stops: [0, 1],
  );
  static const Color notStartingTasksColor = Color(0xff45A0E0);

  static const LinearGradient notStartingTasksBackground = LinearGradient(
    colors: [Color(0xff3A9ADE), Color(0xff5EACE4)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    stops: [0, 1],
  );
  static const Color doneTasksColor = Color(0xff479799);

  static const LinearGradient doneTasksBackground = LinearGradient(
    colors: [Color(0xff3F8B8D), Color(0xff58B2B4)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    stops: [0, 1],
  );
  static const SweepGradient bounsGradient = SweepGradient(
    transform: GradientRotation(3),
    colors: [
      Color(0xff0EAB61), // repeat the first color to complete the circle
      Color(0xff25E68B), // repeat the first color to complete the circle
      Color(0xff0EAB61), // repeat the first color to complete the circle
    ],

    stops: [0, 0.67, 0.96], // full circle (360 degrees)
    tileMode: TileMode.clamp,
  );
  static const SweepGradient detuctionGradient = SweepGradient(
    transform: GradientRotation(3),
    colors: [
      Color(0xffFC6F5F), // repeat the first color to complete the circle
      Color(0xffEFABA3), // repeat the first color to complete the circle
      Color(0xffFC6F5F), // repeat the first color to complete the circle
    ],

    stops: [0, 0.67, 0.96], // full circle (360 degrees)
    tileMode: TileMode.clamp,
  );

  static  LinearGradient insuranceCardGradient = LinearGradient(
    colors: [Color(0xff0C738A), Color(0xff1D3E64).withAlpha(232)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    stops: [0, 1],
  );
}

extension GradientCopyWith on LinearGradient {
  LinearGradient copyWith({
    AlignmentGeometry? begin,
    AlignmentGeometry? end,
    List<Color>? colors,
    List<double>? stops,
    TileMode? tileMode,
    GradientTransform? transform,
  }) {
    return LinearGradient(
      begin: begin ?? this.begin,
      end: end ?? this.end,
      colors: colors ?? this.colors,
      stops: stops ?? this.stops,
      tileMode: tileMode ?? this.tileMode,
      transform: transform ?? this.transform,
    );
  }
}

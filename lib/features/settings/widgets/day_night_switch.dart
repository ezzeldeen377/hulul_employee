import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';

class DayNightSwitch extends StatefulWidget {
  final bool initialValue;
  final ValueChanged<bool> onChanged;
  final double width;
  final double height;
  final double thumbSize;
  final Duration animationDuration;
  final Color activeTrackColor;
  final Color inactiveTrackColor;

  const DayNightSwitch({
    super.key,
    required this.initialValue,
    required this.onChanged,
    this.width = 60.0,
    this.height = 28.0,
    this.thumbSize = 20.0,
    this.animationDuration = const Duration(milliseconds: 300),
    this.activeTrackColor = const Color(0xFF87CEEB),
    this.inactiveTrackColor = const Color(0xFF2C3E50),
  });

  @override
  State<DayNightSwitch> createState() => _DayNightSwitchState();
}

class _DayNightSwitchState extends State<DayNightSwitch> with SingleTickerProviderStateMixin {
  late bool isDay;
  late AnimationController _animationController;
  late Animation<double> _thumbAnimation;

  @override
  void initState() {
    super.initState();
    isDay = widget.initialValue;
    _animationController = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
      value: isDay ? 0.0 : 1.0,
    );
    _thumbAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );
  }

  @override
  void didUpdateWidget(DayNightSwitch oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialValue != widget.initialValue) {
      isDay = widget.initialValue;
      _animationController.animateTo(
        isDay ? 0.0 : 1.0,
        duration: widget.animationDuration,
        curve: Curves.easeInOut,
      );
    }
  }

  void toggle() {
    setState(() {
      isDay = !isDay;
    });
    _animationController.animateTo(
      isDay ? 0.0 : 1.0,
      duration: widget.animationDuration,
      curve: Curves.easeInOut,
    );
    widget.onChanged(isDay);
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      toggled: isDay,
      label: isDay ? 'Switch to night mode' : 'Switch to day mode',
      child: GestureDetector(
        onTap: toggle,
        child: AnimatedContainer(
          duration: widget.animationDuration,
          width: widget.width,
          height: widget.height,
         
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Background SVG
              SvgPicture.asset(
                isDay ? AppIcons.dayBackground : AppIcons.nightBackgroubd,
                width: widget.width,
                height: widget.height,
                fit: BoxFit.cover,
              ),
              // Animated thumb (sun or moon)
              AnimatedBuilder(
                animation: _thumbAnimation,
                builder: (context, child) {
                  return Align(
                    alignment: Alignment(
                      lerpDouble(-1, 1, _thumbAnimation.value)!,
                      0,
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: (widget.width - widget.height) / 8,
                      ),
                      child: SvgPicture.asset(
                        isDay ? AppIcons.sunThumb : AppIcons.moonThumb,
                        width: widget.thumbSize,
                        height: widget.thumbSize,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }
}
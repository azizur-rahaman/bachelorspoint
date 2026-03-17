import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:bachelorspoint/config/app_theme.dart';
import 'package:bachelorspoint/config/color_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BuildAnimatedText extends StatelessWidget {
  const BuildAnimatedText({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: AnimatedTextKit(isRepeatingAnimation: false, animatedTexts: [
        TypewriterAnimatedText(
          text,
          speed: const Duration(milliseconds: 130),
          cursor: ".",
          curve: Curves.bounceInOut,
          textAlign: TextAlign.center,
          textStyle: textThemeCustom.bodyLarge
              ?.copyWith(color: ColorManager.secondary),
        ),
      ]),
    );
  }
}
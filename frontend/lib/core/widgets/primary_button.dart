import 'package:bachelorspoint/config/app_theme.dart';
import 'package:bachelorspoint/config/color_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

Animate buildPrimaryButton({required String title, required bool startLoading, noPadding = false}) {
  return Container(
    height: 50.h,
    margin: noPadding == false? EdgeInsets.symmetric(horizontal: 30.w): null,
    width: double.maxFinite,
    decoration: BoxDecoration(
        color: ColorManager.primary,
        borderRadius: BorderRadius.all(Radius.circular(20.w)),
        boxShadow: [
          BoxShadow(
              color: Colors.grey.withValues(alpha: 0.2),
              spreadRadius: 2,
              blurRadius: 5,
              offset: Offset(0, 5)),
        ]),
    child: Center(
        child: startLoading
            ? LoadingAnimationWidget.horizontalRotatingDots(
                color: Colors.white, size: 30.w)
            : Text(title,
                style: textThemeCustom.headlineSmall?.copyWith(
                    fontSize: 20.sp,
                    color: Colors.white,
                    fontWeight: FontWeight.bold))),
  ).animate().fade().scale();
}

Container buildPrimaryButtonNoAnimation(
    {required String title, required bool startLoading, noPadding = false}) {
  return Container(
    height: 50.h,
    margin: noPadding == false? EdgeInsets.symmetric(horizontal: 30.w): null,
    width: double.maxFinite,
    decoration: BoxDecoration(
        color: ColorManager.primary,
        borderRadius: BorderRadius.all(Radius.circular(40.w)),
        boxShadow: [
          BoxShadow(
              color: Colors.grey.withValues(alpha: 0.2),
              spreadRadius: 2,
              blurRadius: 5,
              offset: Offset(0, 5)),
        ]),
    child: Center(
        child: startLoading
            ? LoadingAnimationWidget.horizontalRotatingDots(
                color: Colors.white, size: 30.w)
            : Text(title,
                style: textThemeCustom.headlineMedium?.copyWith(
                    fontSize: 20.sp,
                    color: Colors.white,
                    fontWeight: FontWeight.bold))),
  );
}

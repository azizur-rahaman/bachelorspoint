import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/core/constants/place_holders.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class PlaceHolderWidget extends StatelessWidget {
  const PlaceHolderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
  width: double.maxFinite,
  height: 690.h - 50.h,
  child: SingleChildScrollView(
    scrollDirection: Axis.vertical,
    child: Shimmer.fromColors(
      baseColor: ColorManager.primary.withValues(alpha: 0.3),
      highlightColor: ColorManager.secondary.withValues(alpha: 0.3),
      child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.max,
                children: [
                  BannerPlaceholder(),
                  TitlePlaceholder(width: double.infinity),
                  SizedBox(height: 16.0),
                  ContentPlaceholder(
                    lineType: ContentLineType.threeLines,
                  ),
                  SizedBox(height: 16.0),
                  TitlePlaceholder(width: 200.0),
                  SizedBox(height: 16.0),
                  ContentPlaceholder(
                    lineType: ContentLineType.twoLines,
                  ),
                  SizedBox(height: 16.0),
                  TitlePlaceholder(width: 200.0),
                  SizedBox(height: 16.0),
                  ContentPlaceholder(
                    lineType: ContentLineType.twoLines,
                  ),
                ],
              ),
    ),
  ),
)
  ;
  }
}
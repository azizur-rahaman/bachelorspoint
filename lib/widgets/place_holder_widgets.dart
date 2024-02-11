import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/utils/place_holders.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class PlaceHolderWidget extends StatelessWidget {
  const PlaceHolderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
  width: double.maxFinite,
  height: double.maxFinite,
  child: Shimmer.fromColors(
    baseColor: ColorManager.primary.withOpacity(0.3),
    highlightColor: ColorManager.secondary.withOpacity(0.3),
    child: Column(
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
)
  ;
  }
}
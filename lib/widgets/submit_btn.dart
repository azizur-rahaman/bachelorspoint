import 'package:bachelorspoint/config/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class SubmitBtnWidget extends StatelessWidget {
  SubmitBtnWidget({super.key, required this.color, required this.onPressed,required this.height, required this.width, this.icon, required this.startLoading, this.title = "Submit"});
  Color color;
  Function() onPressed;
  double height;
  double width;
  Icon? icon;
  bool startLoading = false;
  String? title;

  @override
  Widget build(BuildContext context) {
    return InkWell(
    onTap: onPressed,
    child: Container(
              height: height,
              width: width,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(10.w)
              ),
               child: Center(child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
            
            startLoading
            ? LoadingAnimationWidget.horizontalRotatingDots(
                color: Colors.white, size: 30.w)

                : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                  icon ?? Container(), 
                  icon != null? SizedBox(width: 10.w) : Container(),

                Text(title!, style: textThemeCustom.labelLarge?.copyWith(color: Colors.white))],),
                ],
               ))
           
            ),
  );
  }
}
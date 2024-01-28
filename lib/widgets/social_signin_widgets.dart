import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/porviders/login_options_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

Widget socialSignInWidgets(
    {required LoginOptionsProvider loginOptionsWatch,
    required LoginOptionsProvider loginOptionsRead,
    required BuildContext context}) {
  return Row(
    mainAxisSize: MainAxisSize.max,
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
      //google
      _buildSocialLoginBtn(
          loginOptionsWatch: loginOptionsWatch,
          title: "Google",
          icon: "assets/icons/google-logo.svg",
          onPressed: () async {
            loginOptionsWatch.signUpMethod = "Google";
            await loginOptionsWatch.signInWithGoogle(context: context);
          }),

      _buildSocialLoginBtn(
          loginOptionsWatch: loginOptionsWatch,
          title: "Facebook",
          icon: "assets/icons/facebook-logo.svg",
          onPressed: () async {
            loginOptionsWatch.signUpMethod = "Facebook";
            //! await loginOptionsWatch.signInWithFacebook(context: context);
            debugPrint("Facebook");
          }),
      _buildSocialLoginBtn(
          loginOptionsWatch: loginOptionsWatch,
          title: "Apple",
          onPressed: () {
            loginOptionsWatch.signUpMethod = "Apple";
            debugPrint("Apple");
          })

      //facebook

      //apple

      // Container(
      //   width: 50.w,
      //   height: 50.w,
      //   decoration: BoxDecoration(
      //     color: Color(0xFF090F13),
      //     boxShadow: [
      //       BoxShadow(
      //         blurRadius: 5,
      //         color: Color(0x3314181B),
      //         offset: Offset(0, 2),
      //       )
      //     ],
      //     shape: BoxShape.circle,
      //   ),
      //   alignment: AlignmentDirectional(0, 0),
      //   child: Icon(
      //     Icons.phone_sharp,
      //     color: Colors.white,
      //     size: 24.sp,
      //   ),
      // ),
    ],
  );
}

_buildSocialLoginBtn(
    {required LoginOptionsProvider loginOptionsWatch,
    required String title,
    var icon,
    required Function() onPressed}) {
  return InkWell(
    onTap: onPressed,
    child: Container(
      width: 50.w,
      height: 50.w,
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            blurRadius: 5,
            color: Color(0x3314181B),
            offset: Offset(0, 2),
          )
        ],
        shape: BoxShape.circle,
      ),
      alignment: const AlignmentDirectional(0, 0),
      child:
          loginOptionsWatch.isLoading && loginOptionsWatch.signUpMethod == title
              ? LoadingAnimationWidget.threeRotatingDots(
                  color: ColorManager.primary, size: 25.sp)
              : icon.runtimeType != String
                  ? FaIcon(
                      FontAwesomeIcons.apple,
                      color: Colors.black,
                      size: 24.sp,
                    )
                  : SvgPicture.asset(
                      icon,
                      height: 30.sp,
                      width: 30.sp,
                    ),
    ),
  );
}

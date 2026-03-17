import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

  void comingSoon(){
    Fluttertoast.showToast(msg: "Coming soon...");
  }

Widget socialSignInWidgets(
    {required BuildContext context}) {
  return Row(
    mainAxisSize: MainAxisSize.max,
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
      //google
      _buildSocialLoginBtn(
          title: "Google",
          icon: "assets/icons/google-logo.svg",
          onPressed: () async {
            comingSoon();
          }),

      _buildSocialLoginBtn(
          title: "Facebook",
          icon: "assets/icons/facebook-logo.svg",
          onPressed: () async {
            comingSoon();
          }),
      _buildSocialLoginBtn(
          title: "Apple",
          onPressed: () {
            comingSoon();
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

InkWell _buildSocialLoginBtn(
    {required String title,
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
          icon.runtimeType != String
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

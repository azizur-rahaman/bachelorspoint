import 'package:bachelorspoint/config/app_theme.dart';
import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/porviders/login_options_provider.dart';
import 'package:bachelorspoint/screens/authentication/login/login_page.dart';
import 'package:bachelorspoint/screens/authentication/signup/sign_up_page.dart';
import 'package:bachelorspoint/widgets/build_primary_btn.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounce/flutter_bounce.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:provider/provider.dart';

class LoginOptionsPage extends StatelessWidget {
  const LoginOptionsPage({super.key});

  void comingSoon(){
    Fluttertoast.showToast(msg: "Coming soon...");
  }

  @override
  Widget build(BuildContext context) {
    final watch = context.watch<LoginOptionsProvider>();
    return Scaffold(
      body: SafeArea(
          child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          children: [
            const Spacer(),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              Text("Let's you in",
                  style: textThemeCustom.headlineLarge
                      ?.copyWith(color: Colors.black)),
            ]),
            const Spacer(),
            //start from here
            _buildSocialMediaBtn(
              watch: watch,
              iconPath: "assets/icons/google-logo.svg",
              title: "Google",
              onPressed: () async {

                comingSoon();

                // debugPrint("Clicked!------------");
                // watch.signUpMethod = "Google";
                // await watch.signInWithGoogle(context: context);
              },
            ),

            _buildSocialMediaBtn(
              watch: watch,
              icon: FontAwesomeIcons.facebook,
              iconColor: Colors.blue,
              title: "Facebook",
              onPressed: () async {
                
                comingSoon();
                // debugPrint("facebook sign in cliecked----------");
                // watch.signUpMethod = "Facebook";

                // //!! await watch.signInWithFacebook(context: context);
              },
            ),
            _buildSocialMediaBtn(
              watch: watch,
              icon: FontAwesomeIcons.apple,
              iconColor: Colors.black,
              title: "Apple",
              onPressed: () {
                comingSoon();
              },
            ),
            SizedBox(height: 40.h),
            _makeOrSection(),
            SizedBox(height: 40.h),
            InkWell(
              onTap: () {
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => LoginPage()));
              },
              child: buildPrimaryButtonNoAnimation(
                  title: "Sign In with Password", startLoading: false, noPadding : true),
            ),
            const Spacer(),
            _donHaveAndAccountSignup(context: context, watch: watch),
          ],
        ),
      )),
    );
  }

  Bounce _buildSocialMediaBtn(
      {required LoginOptionsProvider watch,
      dynamic icon,
      Color? iconColor,
      String? iconPath,
      required String title,
      required Function() onPressed}) {
    return Bounce(
      onPressed: onPressed,
      duration: const Duration(milliseconds: 300),
      child: Container(
        height: 50.h,
        width: double.maxFinite,
        margin: EdgeInsets.only(bottom: 10.h),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(20.w)),
            border: Border.all(color: Colors.grey)),
        child: watch.isLoading && watch.signUpMethod == title
            ? Center(
                child: LoadingAnimationWidget.horizontalRotatingDots(
                    color: ColorManager.primary, size: 35.sp),
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(width: 30.w),
                  icon == null
                      ? SvgPicture.asset(
                          iconPath!,
                          height: 35.w,
                          width: 35.w,
                        )
                      : FaIcon(icon,
                          color: iconColor ?? Colors.black, size: 35.w),
                  SizedBox(width: 20.w),
                  Text("Continue with $title",
                      style: textThemeCustom.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold, fontSize: 16.sp)),
                ],
              ),
      ),
    );
  }

  Row _makeOrSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,      children: [
        Container(
            height: 2.h, width: 120.w, color: Colors.grey.withValues(alpha: 0.4)),
        SizedBox(width: 10.w),
        Text("or",
            style: TextStyle(
                fontSize: 18.sp, color: Colors.grey.withValues(alpha: 0.9))),
        SizedBox(width: 10.w),
        Container(
            height: 2.h, width: 120.w, color: Colors.grey.withValues(alpha: 0.4)),
      ],
    );
  }

  Row _donHaveAndAccountSignup(
      {required BuildContext context, required LoginOptionsProvider watch}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("Don't have an account?", style: textThemeCustom.labelLarge?.copyWith(color: ColorManager.secondary),),
        TextButton(
            onPressed: () {
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => SignUpPage()));
            },
            child: Text("Sign Up", style: textThemeCustom.labelLarge?.copyWith(color: ColorManager.primary),))
      ],
    );
  }
}

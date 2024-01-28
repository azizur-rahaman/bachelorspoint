import 'package:bachelorspoint/config/app_theme.dart';
import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/porviders/login_options_provider.dart';
import 'package:bachelorspoint/porviders/login_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class RegistrationPage extends StatelessWidget {
  const RegistrationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final watch = context.watch<LoginProvider>();
    final read = context.read<LoginProvider>();

    final loginOptionsWatch = context.watch<LoginOptionsProvider>();
    final loginOptionsRead = context.watch<LoginOptionsProvider>();
    return Scaffold(
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 35),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //
            SizedBox(
              height: 60.h,
            ),
            Text("Create to your Account",
                style: textThemeCustom.headlineLarge),

            SizedBox(
              height: 30.h,
            ),

            Form(
                child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _buildTextFormField(
                    labelText: 'Email Address', prefixIcon: Icons.mail_rounded),
                SizedBox(height: 20.h),
                _buildTextFormField(
                    labelText: 'Password',
                    prefixIcon: Icons.lock,
                    suffixIcon: watch.showPassword
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    suffixIconFunc: () {
                      read.setShowPassword(
                          visiblePassowrd: !watch.showPassword);
                    }),
                SizedBox(height: 20.h),
                _buildTextFormField(
                    labelText: 'Confirm Password',
                    prefixIcon: Icons.lock,
                    suffixIcon: watch.showPassword
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    suffixIconFunc: () {
                      read.setShowPassword(
                          visiblePassowrd: !watch.showPassword);
                    }),
                SizedBox(
                  height: 30.h,
                ),
                //login button
                InkWell(
                  onTap: () {},
                  child: Container(
                      height: 50.h,
                      width: double.maxFinite,
                      decoration: BoxDecoration(
                        color: ColorManager.primary,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: const [
                          BoxShadow(
                            color: Color.fromARGB(255, 174, 173, 173),
                            blurRadius: 2.0,
                            spreadRadius: 0.0,
                            offset: Offset(
                                2.0, 2.0), // shadow direction: bottom right
                          )
                        ],
                      ),
                      child: Center(
                          child: Text("Sign Up",
                              style: textThemeCustom.titleLarge))),
                ),
                SizedBox(height: 40.h),
                TextButton(
                    onPressed: () {},
                    child: Text(
                      "Forgot the password?",
                      //!! style: textBtnStyle,
                    )),
                SizedBox(height: 20.h),
                TextButton(
                    onPressed: () {},
                    child: Text(
                      "or continue with",
                      style: textThemeCustom.titleMedium,
                    )),
                SizedBox(
                  height: 20.h,
                ),
                //!! socialSignInWidgets(
                //     loginOptionsWatch: loginOptionsWatch,
                //     loginOptionsRead: loginOptionsRead, context:  context),
                SizedBox(
                  height: 50.h,
                ),
                _signUpRow(),
              ],
            ))
          ],
        ),
      )),
    );
  }

  Widget _buildTextFormField(
      {required String labelText,
      required IconData prefixIcon,
      IconData? suffixIcon,
      Function()? suffixIconFunc}) {
    return TextFormField(
      decoration: InputDecoration(
        labelText: labelText,
        enabledBorder: null,
        focusedBorder: null,
        border: const OutlineInputBorder(),
        prefixIcon: Icon(prefixIcon),
        suffixIcon: suffixIcon != null
            ? InkWell(onTap: suffixIconFunc, child: Icon(suffixIcon))
            : const SizedBox(),
      ),
    );
  }

  Widget _signUpRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Already have an account?",
          style: textThemeCustom.titleMedium,
        ),
        TextButton(
          onPressed: () {},
          child: Text("Sign In", // style: textBtnStyle
          ),
        ),
      ],
    );
  }
}

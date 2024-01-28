import 'package:bachelorspoint/config/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounce/flutter_bounce.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class ForgetPasswordPage extends StatefulWidget {
  ForgetPasswordPage({super.key});

  @override
  State<ForgetPasswordPage> createState() => _ForgetPasswordPageState();
}

class _ForgetPasswordPageState extends State<ForgetPasswordPage> {
  final _formKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
              top: 20.h,
              // bottom: MediaQuery.of(context).viewInsets.bottom,
              left: 30.w,
              right: 30.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(height: 20.h),

                //top
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  SvgPicture.asset(
                    "assets/images/new_password.svg",
                    height: 220.h,
                    width: (MediaQuery.of(context).size.width) - 40.w,
                    fit: BoxFit.cover,
                  )
                ]),
                SizedBox(height: 30.h),
                //! buildTitleText(title: "Forget Password?"),
                Text(
                  "Enter your email address. We will send you a email with reset password link.",
                  style: textThemeCustom.labelMedium,
                ),
                SizedBox(height: 40.h),
                Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        _buildTextFormField(
                            title: "Enter your Email",
                            controller: _emailController),
                      ],
                    )),

                SizedBox(height: 40.h),
                // _submitBtn(context: context, watch: watch, read: read),

                SizedBox(
                  height: 20.h,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  _buildTextFormField(
      {required String title, required TextEditingController controller}) {
    return SizedBox(
      width: double.maxFinite,
      child: TextFormField(
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "Empty Email!";
          }
          return null;
        },
        controller: controller,
        decoration: InputDecoration(
            prefixIcon: controller == _emailController
                ? const Icon(Icons.email_outlined)
                : const Icon(Icons.lock_outline),
            suffixIcon: controller == _emailController
                ? null
                : const Icon(Icons.visibility_off_outlined),
            border: const OutlineInputBorder(),
            labelText: title),
      ),
    );
  }

  //!! _submitBtn(
  //     {required BuildContext context,
  //     required ForgetPasswordProvider watch,
  //     required ForgetPasswordProvider read}) {
  //   return Bounce(
  //     onPressed: watch.isLoading
  //         ? () {}
  //         : () async {
  //             watch.updateIsLoading();
  //             if (_formKey.currentState!.validate() &&
  //                 EmailValidator.validate(_emailController.text)) {
  //               await watch.sendForgetPassowrdEmail(
  //                   email: _emailController.text);
  //               if (context.mounted) {
  //                 flutterToast(
  //                     context: context,
  //                     title: "Success, Check your email",
  //                     textColor: Colors.green.withOpacity(0.6));
  //                 watch.updateIsLoading();

  //                 await Future.delayed(const Duration(seconds: 1));
  //                 if (context.mounted) Navigator.pop(context);
  //               }
  //             } else {
  //               flutterToast(
  //                   context: context,
  //                   title: "Something is wrong!",
  //                   textColor: Colors.red.withOpacity(0.5));
  //               watch.updateIsLoading();
  //             }
  //           },
  //     duration: const Duration(milliseconds: 300),
  //     child:
  //         buildPrimaryButton(title: "Continue", startLoading: watch.isLoading),
  //   );
  // }

}

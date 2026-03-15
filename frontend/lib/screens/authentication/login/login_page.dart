import 'package:bachelorspoint/config/app_theme.dart';
import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/porviders/login_options_provider.dart';
import 'package:bachelorspoint/porviders/login_provider.dart';
import 'package:bachelorspoint/resources/auth_methods.dart';
import 'package:bachelorspoint/screens/authentication/signup/sign_up_page.dart';
import 'package:bachelorspoint/screens/home_view.dart';
import 'package:bachelorspoint/widgets/build_primary_btn.dart';
import 'package:bachelorspoint/widgets/social_signin_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  final _passwordController = TextEditingController();

  bool hidePassword = true;
  bool checkBoxValue = false;
  bool isloginStart = false;


  void startLogin(){
    setState(() {
      isloginStart = !isloginStart;
    });
  }

  @override
  void dispose() {
    super.dispose();
    _emailController.dispose();
    _passwordController.dispose();
  }

  void comingSoon(){
    Fluttertoast.showToast(msg: "Coming soon...");
  }
  
  @override
  Widget build(BuildContext context) {
    final watch = context.watch<LoginProvider>();
    final loginOptionsWatch = context.watch<LoginOptionsProvider>();
    final loginOptionsRead = context.watch<LoginOptionsProvider>();

    return Scaffold(
      body: SafeArea(
          child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
              right: 35.w,
              left: 35.w,
              bottom: MediaQuery.viewInsetsOf(context).bottom),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 60.h),
              Text("Login to your\nAccount",
                  style: textThemeCustom.headlineLarge
                      ?.copyWith(color: Colors.black)),
              SizedBox(height: 40.h),
              Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      _buildTextFormField(
                          labelText: 'Email',
                          controller: _emailController,
                          prefixIcon: Icons.mail_rounded),
                      SizedBox(height: 15.h),
                      _buildTextFormField(
                          labelText: 'Password',
                          controller: _passwordController,
                          prefixIcon: Icons.lock,
                          suffixIcon: !hidePassword
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          suffixIconFunc: () {
                            setState(() {
                              hidePassword = !hidePassword;
                            });
                          }),
                      SizedBox(height: 10.h),
                      _rememberMe(),
                      SizedBox(height: 10.h),
                      //login button

                              InkWell(
                              onTap: isloginStart? (){} : () async {
                                
                                FocusScope.of(context).unfocus();
                                startLogin();
                                if (_formKey.currentState!.validate()) {
                                  bool result = await AuthMethods().loginUser(email: _emailController.text, password: _passwordController.text, context: context);

                                  if(result) debugPrint("Login sucess <----");
                                  if(context.mounted && result) {
                                    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => HomeView()), (route) => false);
                                  }
                                }
                                startLogin();
                              },
                              
                              child: buildPrimaryButtonNoAnimation(
                                  title: "Login",
                                  startLoading: isloginStart, noPadding: true),
                          ),
                      SizedBox(height: 15.h),

                      //forget password
                      TextButton(
                          onPressed: () {
                              Fluttertoast.showToast(msg: "Coming soon..");
                          },
                          child: Text("Forgot the password?",
                          style: textThemeCustom.labelLarge?.copyWith(color: ColorManager.primary),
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
                      socialSignInWidgets(
                          loginOptionsWatch: loginOptionsWatch,
                          loginOptionsRead: loginOptionsRead,
                          context: context),
                      SizedBox(
                        height: 30.h,
                      ),
                      _signUpRow(watch: watch, context: context),
                      SizedBox(height: 30.h),
                    ],
                  ))
            ],
          ),
        ),
      )),
     
    );
  }

  Widget _buildTextFormField(
      {
      required String labelText,
      required TextEditingController controller,
      required IconData prefixIcon,
      IconData? suffixIcon,
      Function()? suffixIconFunc}) {
    return SizedBox(
     
      child: TextFormField(
        controller: controller,
        validator: (value) {
          if(_emailController.text.isEmpty || _passwordController.text.isEmpty){
              Fluttertoast.showToast(msg: "Fill-Up the form correctly");
          }
          return null;
        },
        obscureText: labelText == "Password" ? hidePassword : false,
        keyboardType: labelText == "Email"
            ? TextInputType.emailAddress
            : TextInputType.text,
        decoration: InputDecoration(
          labelText: labelText,
          enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                width: 2,
                color: ColorManager.primary.withValues(alpha: 0.5))
            ),
        focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                width: 2,
                color: ColorManager.primary.withValues(alpha: 0.5))
            ),
            error: null,
            errorMaxLines: 0,
          errorBorder: OutlineInputBorder(
              borderSide: BorderSide(
                width: 2,
                color: ColorManager.errorColor.withValues(alpha: 0.5))
            ),
          prefixIcon: Icon(prefixIcon,  color: Colors.black.withValues(alpha: 0.5)),
          suffixIcon: suffixIcon != null
              ? InkWell(onTap: suffixIconFunc, child: Icon(suffixIcon))
              : const SizedBox(),
        ),
      ),
    );
  }

  Widget _rememberMe() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Checkbox(
          value: checkBoxValue,
          onChanged: (value) {
            setState(() {
              checkBoxValue = !checkBoxValue;
            });
          },
          shape: const CircleBorder(),
          activeColor: ColorManager.secondary,
          checkColor: ColorManager.secondary,
         
          fillColor: WidgetStateProperty.all(ColorManager.primaryTextColor)),
        Text("Remember me", style: textThemeCustom.labelLarge)
      ],
    );
  }

  Widget _signUpRow(
      {required LoginProvider watch, required BuildContext context}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Don't have account?",
          style: textThemeCustom.titleMedium,
        ),
        TextButton(
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => SignUpPage()));
          },
          child: Text("Sign Up", style: textThemeCustom.titleMedium?.copyWith(color: ColorManager.primary),),
        ),
      ],
    );
  }
}

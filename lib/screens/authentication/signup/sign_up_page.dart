import 'package:bachelorspoint/config/app_theme.dart';
import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/porviders/login_options_provider.dart';
import 'package:bachelorspoint/porviders/sign_up_provider.dart';
import 'package:bachelorspoint/resources/auth_methods.dart';
import 'package:bachelorspoint/screens/authentication/login/login_page.dart';
import 'package:bachelorspoint/screens/home_view.dart';
import 'package:bachelorspoint/utils/check_valid_email.dart';
import 'package:bachelorspoint/widgets/build_primary_btn.dart';
import 'package:bachelorspoint/widgets/social_signin_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounce/flutter_bounce.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';


class SignUpPage extends StatefulWidget {
  SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();


  bool isSignupStart = false;
  bool dontPassword = true;


startSignUp(){
  setState(() {
    isSignupStart = !isSignupStart;
  });
}

  setDontPassword() {
    setState(() {
      dontPassword = !dontPassword;
    });
  }



String? validateForm() {
  if (_nameController.text.isEmpty ||
      _emailController.text.isEmpty ||
      _passwordController.text.isEmpty ||
      _confirmPasswordController.text.isEmpty) {
    return "Fill-Up the form correctly";
  } else if (!isEmailValid(_emailController.text)) {
    return "Email is not valid!";
  } else if (_passwordController.text != _confirmPasswordController.text) {
    return "Password did not match !";
  }
  return null;
}

bool validateAndShowToast() {
  String? validationResult = validateForm();
  if (validationResult != null) {
    Fluttertoast.showToast(msg: validationResult);
    return false;
  }
  return true;
}



@override
  void dispose() {
    super.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final watch = context.watch<SignUpProvider>();
    final read = context.read<SignUpProvider>();

    final loginOptionsWatch = context.watch<LoginOptionsProvider>();
    final loginOptionsRead = context.watch<LoginOptionsProvider>();
    return Scaffold(
      body: SafeArea(
          child: Padding(
        padding: EdgeInsets.all(20.w),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 10.h),
              Row(mainAxisAlignment: MainAxisAlignment.start, children: [
                Text("Create your\nAccount",
                    style: textThemeCustom.displayMedium
                        ?.copyWith(color: Colors.black, fontSize: 40.sp, )),
              ]),
              SizedBox(height: 20.h),
              Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      _buildTextFormField(
                          watch: watch,
                          labelText: 'Full Name',
                          controller: _nameController,
                          prefixIcon: Icons.abc),
                      SizedBox(height: 15.h),
                      _buildTextFormField(
                          watch: watch,
                          labelText: 'Email',
                          controller: _emailController,
                          prefixIcon: Icons.mail_rounded),
                      SizedBox(height: 15.h),
                      _buildTextFormField(
                          watch: watch,
                          labelText: 'Password',
                          controller: _passwordController,
                          prefixIcon: Icons.lock,
                          suffixIcon: dontPassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          suffixIconFunc: () {
                            setDontPassword();
                          }),

                      SizedBox(height: 15.h),
                      _buildTextFormField(
                          watch: watch,
                          labelText: 'Confirm Password',
                          controller: _confirmPasswordController,
                          prefixIcon: Icons.lock,
                          suffixIcon: dontPassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          suffixIconFunc: () {
                            setDontPassword();
                          }),
                      SizedBox(
                        height: 20.h,
                      ),
                      isSignupStart
                          ? buildPrimaryButtonNoAnimation(
                              title: "Sign Up", startLoading: true, noPadding : true)
                          : Bounce(
                              onPressed: 
                              
                              () async{
                                

                                 bool validated = validateAndShowToast();
                                
                                startSignUp();
                                bool result = false;
                                if(validated && _passwordController.text == _confirmPasswordController.text){
                                  
                                  debugPrint("0");
                                  FocusScope.of(context).unfocus();

                                  debugPrint("1");

                                  result = await AuthMethods().signUpUser(name: _nameController.text, email: _emailController.text, password: _passwordController.text);
                                  
                                  if(context.mounted && result){
                                      Fluttertoast.showToast(msg: "User creation success");
                                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomeView()));
                                  }

                                  debugPrint("2");
                                }

                                startSignUp();
                              },
                              duration: const Duration(milliseconds: 300),
                              child: buildPrimaryButton(
                                  title: "Sign Up", startLoading: false, noPadding: true),
                            ),
                    ],
                  )),
              SizedBox(height: 10.h),
              TextButton(
                  onPressed: () {},
                  child: Text("Forgot the password?", style: textThemeCustom.labelLarge?.copyWith(color: ColorManager.primary),)),

             
              Text(
                "or continue with",
                style:
                    textThemeCustom.titleMedium?.copyWith(color: Colors.black),
              ),
              SizedBox(
                height: 20.h,
              ),
              socialSignInWidgets(
                  loginOptionsWatch: loginOptionsWatch,
                  loginOptionsRead: loginOptionsRead,
                  context: context),
                  
              SizedBox(
                height: 20.h,
              ),
              _singInRow(),
            ],
          ),
        ),
      )),
    );
  }

  Widget _buildTextFormField(
      {required SignUpProvider watch,
      required String labelText,
      required TextEditingController controller,
      required IconData prefixIcon,
      IconData? suffixIcon,
      Function()? suffixIconFunc}) {
    return SizedBox(
      height: 55.h,
      child: TextFormField(
      
        controller: controller,
        
        obscureText: labelText == "Password" || labelText == "Confirm Password"
            ? dontPassword
            : false,
        keyboardType: labelText == "Email"
            ? TextInputType.emailAddress
            : TextInputType.text,
        decoration: InputDecoration(
          labelText: labelText,
        enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              width: 2,
              color: ColorManager.primary.withOpacity(0.5))
          ),
      focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              width: 2,
              color: ColorManager.primary.withOpacity(0.5))
          ),
          error: null,
          errorMaxLines: 0,
        errorBorder: OutlineInputBorder(
            borderSide: BorderSide(
              width: 2,
              color: ColorManager.errorColor.withOpacity(0.5))
          ),
          prefixIcon: Icon(prefixIcon, color: Colors.black.withOpacity(0.5),),
          suffixIcon: suffixIcon != null
              ? InkWell(onTap: suffixIconFunc, child: Icon(suffixIcon))
              : const SizedBox(),
        ),
      ),
    );
  }


  Widget _singInRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Already have an account?",
          style: textThemeCustom.titleMedium
              ?.copyWith(color: ColorManager.secondary),
        ),
        TextButton(
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => LoginPage()));
          },
          child: Text("Sign In", style:textThemeCustom.titleMedium?.copyWith(color: ColorManager.primary)),
        ),
      ],
    );
  }
}

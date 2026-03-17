import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../config/app_theme.dart';
import '../../../../config/color_manager.dart';
import '../../../../core/widgets/primary_button.dart';
import '../providers/auth_provider.dart';
import 'package:bachelorspoint/features/home/presentation/pages/home_page.dart';
import 'sign_up_page.dart';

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
  bool isLoading = false;

  void updateIsLoading() {
    setState(() {
      isLoading = !isLoading;
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 35.w),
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
                    children: [
                      _buildTextFormField(
                        labelText: 'Email',
                        controller: _emailController,
                        prefixIcon: Icons.mail_rounded,
                      ),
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
                        },
                      ),
                      SizedBox(height: 10.h),
                      _rememberMe(),
                      SizedBox(height: 20.h),
                      InkWell(
                        onTap: authProvider.isLoading
                            ? null
                            : () async {
                                FocusScope.of(context).unfocus();
                                if (_formKey.currentState!.validate()) {
                                  updateIsLoading();
                                  final success = await authProvider.login(
                                    _emailController.text,
                                    _passwordController.text,
                                  );
                                  updateIsLoading();
                                  if (success && context.mounted) {
                                    Navigator.pushAndRemoveUntil(
                                      context,
                                      MaterialPageRoute(
                                          builder: (_) => const HomePage()),
                                      (route) => false,
                                    );
                                  }
                                }
                              },
                        child: buildPrimaryButtonNoAnimation(
                          title: "Login",
                          startLoading: authProvider.isLoading || isLoading,
                          noPadding: true,
                        ),
                      ),
                      SizedBox(height: 30.h),
                      _signUpRow(context),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextFormField({
    required String labelText,
    required TextEditingController controller,
    required IconData prefixIcon,
    IconData? suffixIcon,
    Function()? suffixIconFunc,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: labelText == "Password" ? hidePassword : false,
      keyboardType: labelText == "Email"
          ? TextInputType.emailAddress
          : TextInputType.text,
      decoration: InputDecoration(
        labelText: labelText,
        prefixIcon: Icon(prefixIcon, color: Colors.black.withValues(alpha: 0.5)),
        suffixIcon: suffixIcon != null
            ? InkWell(onTap: suffixIconFunc, child: Icon(suffixIcon))
            : null,
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'This field is required';
        }
        return null;
      },
    );
  }

  Widget _rememberMe() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Checkbox(
          value: checkBoxValue,
          onChanged: (value) {
            setState(() {
              checkBoxValue = value ?? false;
            });
          },
          shape: const CircleBorder(),
          activeColor: ColorManager.primary,
        ),
        Text("Remember me", style: textThemeCustom.labelLarge)
      ],
    );
  }

  Widget _signUpRow(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("Don't have account?", style: textThemeCustom.titleMedium),
        TextButton(
          onPressed: () {
            Navigator.push(
                context, MaterialPageRoute(builder: (_) => const SignUpPage()));
          },
          child: Text(
            "Sign Up",
            style: textThemeCustom.titleMedium?.copyWith(color: ColorManager.primary),
          ),
        ),
      ],
    );
  }
}

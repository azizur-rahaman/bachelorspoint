import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../../../../config/app_theme.dart';
import '../../../../config/color_manager.dart';
import '../../../../core/widgets/primary_button.dart';
import '../providers/auth_provider.dart';
import 'package:bachelorspoint/features/home/presentation/pages/dashboard_page.dart';
import 'login_page.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool hidePassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal:35.w),
            child: Column(
              children: [
                SizedBox(height: 60.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text("Create your\nAccount",
                        style: textThemeCustom.displayMedium?.copyWith(
                            color: Colors.black.withValues(alpha: 0.5),
                            fontSize: 40.sp)),
                  ],
                ),
                SizedBox(height: 40.h),
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      _buildTextFormField(
                        labelText: 'Full Name',
                        controller: _nameController,
                        prefixIcon: Icons.abc,
                      ),
                      SizedBox(height: 15.h),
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
                        suffixIcon: hidePassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        suffixIconFunc: () {
                          setState(() {
                            hidePassword = !hidePassword;
                          });
                        },
                      ),
                      SizedBox(height: 15.h),
                      _buildTextFormField(
                        labelText: 'Confirm Password',
                        controller: _confirmPasswordController,
                        prefixIcon: Icons.lock,
                        suffixIcon: hidePassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        suffixIconFunc: () {
                          setState(() {
                            hidePassword = !hidePassword;
                          });
                        },
                      ),
                      SizedBox(height: 30.h),
                      InkWell(
                        onTap: authProvider.isLoading
                            ? null
                            : () async {
                                FocusScope.of(context).unfocus();
                                if (_formKey.currentState!.validate()) {
                                  if (_passwordController.text !=
                                      _confirmPasswordController.text) {
                                    Fluttertoast.showToast(
                                        msg: "Passwords do not match");
                                    return;
                                  }
                                  final success = await authProvider.signup(
                                    _nameController.text,
                                    _emailController.text,
                                    _passwordController.text,
                                  );
                                  if (success && context.mounted) {
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                          builder: (_) => const DashboardPage(
                                                isDataLoading: false,
                                              )),
                                    );
                                  }
                                }
                              },
                        child: buildPrimaryButtonNoAnimation(
                          title: "Sign Up",
                          startLoading: authProvider.isLoading,
                          noPadding: true,
                        ),
                      ),
                      SizedBox(height: 30.h),
                      _signInRow(context),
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
      obscureText: (labelText == "Password" || labelText == "Confirm Password")
          ? hidePassword
          : false,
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

  Widget _signInRow(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("Already have an account?", style: textThemeCustom.titleMedium),
        TextButton(
          onPressed: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => const LoginPage()));
          },
          child: Text(
            "Sign In",
            style: textThemeCustom.titleMedium?.copyWith(color: ColorManager.primary),
          ),
        ),
      ],
    );
  }
}

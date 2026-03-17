import 'package:bachelorspoint/config/app_theme.dart';
import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/features/mess/presentation/pages/create_mess_page.dart';
import 'package:bachelorspoint/core/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

const profileCircleAvatar = "https://yt3.googleusercontent.com/ytc/AIf8zZScUXLv7bt13CTq64XgWmqc5Zr6wfj9bhRiaypLbg=s900-c-k-c0x00ffffff-no-rj";

class NoMessFoundWidget extends StatefulWidget {
  const NoMessFoundWidget({super.key});

  @override
  State<NoMessFoundWidget> createState() => _NoMessFoundWidgetState();
}

class _NoMessFoundWidgetState extends State<NoMessFoundWidget> {
  final _messidController = TextEditingController();
  final _passowrdController = TextEditingController();

  bool dontPassword = true;
  bool startLoading = false;

  void updateStartLoading(bool isLoading) {
    setState(() {
      startLoading = isLoading;
    });
  }

  @override
  void dispose() {
    super.dispose();
    _messidController.dispose();
    _passowrdController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: _buildJoinAMessWithId(context: context));
  }

  Widget _buildJoinAMessWithId({required BuildContext context}) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: 30.h),
          Center(
              child: SizedBox(
            height: 50.h,
            width: 50.h,
            child: const CircleAvatar(
              backgroundImage: NetworkImage(profileCircleAvatar),
            ),
          )),
          SizedBox(height: 10.h),
          Text(
            "Join a mess with an ID",
            style: textThemeCustom.labelLarge,
          ),
          _buildForm(context: context),
        ],
      ),
    );
  }

  Padding _buildForm({required BuildContext context}) {
    return Padding(
      padding: EdgeInsets.all(50.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Mess ID", style: textThemeCustom.bodyMedium),
          SizedBox(height: 10.h),
          _buildTextFormField(
              controller: _messidController,
              labelText: "Mess ID",
              prefixIcon: FontAwesomeIcons.burger),
          SizedBox(height: 20.h),
          Text("Passcode", style: textThemeCustom.bodyMedium),
          SizedBox(height: 10.h),
          _buildTextFormField(
              controller: _passowrdController,
              labelText: "Password",
              prefixIcon: Icons.password),
          SizedBox(height: 40.h),
          InkWell(
            onTap: () async {
              FocusScope.of(context).unfocus();

              updateStartLoading(true);
              if (_messidController.text.isNotEmpty &&
                  _passowrdController.text.isNotEmpty) {
                // TODO: Wire to MessProvider
                Fluttertoast.showToast(msg: "Join Mess Coming Soon...");
              } else {
                Fluttertoast.showToast(msg: "Empty field found!");
              }
              updateStartLoading(false);
            },
            child: buildPrimaryButtonNoAnimation(
                title: "Join Mess", startLoading: startLoading, noPadding: true),
          ),
          SizedBox(height: 30.h),
          _makeOrSection(),
          SizedBox(height: 30.h),
          InkWell(
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const CreateMessPage()));
            },
            child: buildPrimaryButtonNoAnimation(
                title: "Create Mess", startLoading: false, noPadding: true),
          ),
        ],
      ),
    );
  }

  Widget _buildTextFormField({
    required TextEditingController controller,
    required String labelText,
    required dynamic prefixIcon,
    dynamic suffixIcon,
    Function()? func,
  }) {
    return TextFormField(
      controller: controller,
      validator: (value) {
        return null;
      },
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
                width: 2, color: ColorManager.primary.withValues(alpha: 0.5))),
        focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
                width: 2, color: ColorManager.primary.withValues(alpha: 0.5))),
        error: null,
        errorMaxLines: 0,
        errorBorder: OutlineInputBorder(
            borderSide: BorderSide(
                width: 2, color: ColorManager.errorColor.withValues(alpha: 0.5))),
        prefixIcon: prefixIcon is IconData
            ? Icon(prefixIcon, color: Colors.black.withValues(alpha: 0.5))
            : FaIcon(prefixIcon, color: Colors.black.withValues(alpha: 0.5)),
        suffixIcon: suffixIcon != null
            ? InkWell(
                onTap: func,
                child:
                    suffixIcon is IconData ? Icon(suffixIcon) : FaIcon(suffixIcon))
            : const SizedBox(),
      ),
    );
  }

  Row _makeOrSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
            height: 2.h,
            width: 100.w,
            color: Colors.grey.withValues(alpha: 0.4)),
        SizedBox(width: 10.w),
        Text("or",
            style: TextStyle(
                fontSize: 18.sp, color: Colors.grey.withValues(alpha: 0.9))),
        SizedBox(width: 10.w),
        Container(
            height: 2.h,
            width: 100.w,
            color: Colors.grey.withValues(alpha: 0.4)),
      ],
    );
  }
}
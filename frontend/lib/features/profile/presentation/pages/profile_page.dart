import 'package:bachelorspoint/config/app_theme.dart';
import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/features/auth/presentation/providers/auth_provider.dart';
import 'package:bachelorspoint/features/home/presentation/pages/feedback_page.dart';
import 'package:bachelorspoint/features/home/presentation/pages/welcome_page.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

const String userAvatar =
    "https://www.pngmart.com/files/22/User-Avatar-Profile-PNG-Isolated-Transparent-Picture.png";

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();

    return Scaffold(
      body: SafeArea(
          minimum: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 20.h),
                _buildProfileImageSection(authProvider: authProvider),
                SizedBox(height: 20.h),
                _accountSettings(context: context, authProvider: authProvider),
                SizedBox(height: 30.h),
              ],
            ),
          )),
    );
  }

  Column _buildProfileImageSection({required AuthProvider authProvider}) {
    final user = authProvider.user;
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
            height: 150.w,
            width: 150.w,
            child: Stack(children: [
              CachedNetworkImage(
                height: 150.w,
                width: 150.w,
                repeat: ImageRepeat.noRepeat,
                alignment: Alignment.center,
                imageUrl: user?.photoUrl ?? userAvatar,
                imageBuilder: (context, imageProvider) {
                  return Container(
                    width: 150.w,
                    height: 150.w,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(75.w)),
                        image: DecorationImage(
                            image: imageProvider, fit: BoxFit.cover)),
                  );
                },
                placeholder: (context, url) => const CircularProgressIndicator(
                  color: Colors.black,
                ),
              ),
              Positioned(
                bottom: 0,
                right: 10.w,
                child: Container(
                  height: 35.w,
                  width: 35.w,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(10.w)),
                      color: ColorManager.secondary),
                  child: Center(
                    child: IconButton(
                        iconSize: 20.w,
                        onPressed: () {
                          Fluttertoast.showToast(msg: "Coming soon...");
                        },
                        icon: const FaIcon(
                          FontAwesomeIcons.penToSquare,
                          color: Colors.white,
                        )),
                  ),
                ),
              ),
            ])),
        SizedBox(height: 20.h),
        Text(user?.name ?? "Guest User",
            style: textThemeCustom.headlineMedium
                ?.copyWith(fontWeight: FontWeight.bold)),
        SizedBox(height: 10.h),
        Text(user?.email ?? "",
            style: textThemeCustom.labelLarge
                ?.copyWith(fontWeight: FontWeight.bold)),
      ],
    );
  }

  Column _accountSettings(
      {required BuildContext context, required AuthProvider authProvider}) {
    iconBtn({required String title, dynamic icon, required Function() onPressed}) {
      return TextButton.icon(
          onPressed: onPressed,
          icon: icon is Widget ? icon : const SizedBox(),
          label: Text(
            title,
            style: const TextStyle(color: Colors.black),
          ));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            makeTitleText(title: "Account Settings"),
          ],
        ),
        SizedBox(height: 23.h),
        Padding(
          padding: EdgeInsets.all(5.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              iconBtn(
                title: "Edit Profile",
                icon: SvgPicture.asset("assets/icons/user-regular.svg",
                    height: 24.w, width: 24.w),
                onPressed: () {
                  Fluttertoast.showToast(msg: "Coming soon...");
                },
              ),
              SizedBox(height: 20.h),
              iconBtn(
                title: "Change Password",
                icon: SvgPicture.asset("assets/icons/lock.svg",
                    height: 24.w, width: 24.w),
                onPressed: () {
                  Fluttertoast.showToast(msg: "Coming soon...");
                },
              ),
              SizedBox(height: 20.h),
              iconBtn(
                title: "Feedback",
                icon: const Icon(
                  Icons.help_outline,
                  color: Colors.black,
                  size: 24,
                ),
                onPressed: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const FeedbackPage()));
                },
              ),
              SizedBox(height: 20.h),
              iconBtn(
                  title: "Logout",
                  icon: const Icon(Icons.logout, color: Colors.red),
                  onPressed: () async {
                    await authProvider.logout();
                    if (context.mounted) {
                      Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (_) => WelcomePage()),
                          (route) => false);
                    }
                  })
            ],
          ),
        ),
      ],
    );
  }

  Text makeTitleText({required String title}) {
    return Text(
      title,
      style:
          textThemeCustom.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
    );
  }
}

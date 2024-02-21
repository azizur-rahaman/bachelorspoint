
import 'package:bachelorspoint/config/app_theme.dart';
import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/porviders/mess_provider.dart';
import 'package:bachelorspoint/porviders/personal_info_provider.dart';
import 'package:bachelorspoint/porviders/user_provider.dart';
import 'package:bachelorspoint/screens/feedback_view.dart';
import 'package:bachelorspoint/screens/welcome_page.dart';
import 'package:bachelorspoint/utils/constants.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

const USER_AVATAR = "https://www.pngmart.com/files/22/User-Avatar-Profile-PNG-Isolated-Transparent-Picture.png";

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    UserProvider user = context.watch<UserProvider>();

    debugPrint("Buidling Setting page ui");
    return Scaffold(
      body: SafeArea(
          minimum: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 20.h),
                //app bar
                // _buildAppBar(),
                SizedBox(height: 20.h),

                // profile image section
                _buildProfileImageSection(userProvider: user),
                SizedBox(height: 20.h),
                
                SizedBox(height: 20.h),

                _accountSettings(context: context, watch: user),
                SizedBox(height: 30.h),
              ],
            ),
          )),
    );
  }

  _buildAppBar() {
    return Row(
      children: [
        Image.asset(
          "assets/brand-logo.png",
          height: 70.w,
          width: 70.w,
          fit: BoxFit.contain,
        ),
        SizedBox(width: 10.w),
        Text(
          "Profile",
          style: textThemeCustom.headlineMedium
              ?.copyWith(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  _buildProfileImageSection({required UserProvider userProvider}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
            height: 150.w,
            width: 150.w,
            child: Stack(children: [
              CachedNetworkImage(
                height: 150.w,
                width: 150.w,
                repeat: ImageRepeat.noRepeat,
                alignment: Alignment.center,
                imageUrl: userProvider.user.photoUrl ?? DEFAULT_USER_AVATAR_NETWORK,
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
                placeholder: (context, url) => CircularProgressIndicator(
                  color: Colors.black,
                ),
                // errorWidget: (context, url, error) => const Icon(Icons.error),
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
                          //go to edit profile
                        },
                        icon: const FaIcon(
                          Icons.edit,
                          color: Colors.white,
                        )),
                  ),
                ),
              ),
            ])),
        SizedBox(height: 20.h),
        Text(userProvider.user.name,
            style: textThemeCustom.headlineMedium
                ?.copyWith(fontWeight: FontWeight.bold)),
        SizedBox(height: 10.h),
        Text( userProvider.user.email,
            style: textThemeCustom.labelLarge
                ?.copyWith(fontWeight: FontWeight.bold)),
      ],
    );
  }

  _accountSettings(
      {required BuildContext context, required UserProvider watch}) {
    iconBtn({required String title, var icon, required Function() onPressed}) {
      return TextButton.icon(
          onPressed: onPressed,
          icon: icon,
          label: Text(
            title,
            style: TextStyle(
              color: Colors.black
            ),
          ));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        //title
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
                onPressed: () async {
                    Fluttertoast.showToast(msg: "Coming soon...");
                    debugPrint("Edit Profile Pressed");
                },
              ),
              SizedBox(height: 20.h),

              //change password icon button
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
                icon: const FaIcon(
                  Icons.help_outline,
                  color: Colors.black,
                  size: 24,
                ),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => FeedBackView()));
                },
              ),

              iconBtn(title: "Logout", 
              icon: Icon(Icons.logout, color: Colors.red),
              onPressed: () {
                UserProvider userProvider = Provider.of<UserProvider>(context, listen: false);
                MessProvider messProvider = Provider.of<MessProvider>(context, listen: false);
                PersonalInfoProvider personalInfoProvider = Provider.of<PersonalInfoProvider>(context, listen: false);

                multiProviderKey = GlobalKey();


                

                FirebaseAuth.instance.signOut();
                Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => WelcomePage()), (route) => false);
              })
            ],
          ),
        ),
      ],
    );
  }


  makeTitleText({required String title}) {
    return Text(
      title,
      style:
          textThemeCustom.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
    );
  }
}

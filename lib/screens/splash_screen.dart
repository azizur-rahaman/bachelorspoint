import 'package:bachelorspoint/config/app_theme.dart';
import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/resources/init_data.dart';
import 'package:bachelorspoint/screens/authentication/authentication_cheker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {


 @override
  void initState() { 
    super.initState();
    loadData();
    splashScreen();
  }

    loadData()async{
      await InitData.init(context: context);
    }

  splashScreen()async{
    await Future.delayed(const Duration(seconds: 3));
    
    if(context.mounted){
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const AuthenticationChecker()));
    }
  }

  @override
  Widget build(BuildContext context) {

    // FirebaseAuth.instance.signOut();
    
    return Scaffold(
        body: SafeArea(
      child: Stack(
        children: [

          _buildSplashScreen()
        
        ],
      ),
    ));
  }

  _buildSplashScreen() {
    return Container(
      height: double.maxFinite,
      width: double.maxFinite,
      decoration: const BoxDecoration(color: ColorManager.thirdColor),
      child: Stack(children: [
        Align(
            alignment: Alignment.center,
            child: SvgPicture.asset("assets/images/bachelorspoint.svg",
                height: 150.w, width: 150.w)),

                Positioned(
                  bottom: 30.h,
                  left: 0,
                  right: 0,
                  child: Center(child: Text("A product of Quantumsoftwares", style: textThemeCustom.labelSmall?.copyWith(color: Colors.black),))),
        Positioned(
            bottom: 70.h,
            left: 0,
            right: 0,
            child: Center(
              child: LoadingAnimationWidget.horizontalRotatingDots(
                color: ColorManager.secondary,
                size: 80.w,
              ),
            ))
      ]),
    );
  }
}

import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:bachelorspoint/config/app_theme.dart';
import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/screens/authentication/login_options/login_options_page.dart';
import 'package:bachelorspoint/widgets/animated_text.dart';
import 'package:bachelorspoint/widgets/build_primary_btn.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:lottie/lottie.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {

  int currentIndex = 0;

  List<String> textList = [
    "Magic begins here\nintroducing \nBachelors Point.",
    "Welcome to Bachelors Point.",
    "Say goodbye to messy meals, hello to happy hours."
  ];
  List<String> imagePathList = [
    "assets/lottie/katakati.json",
    "assets/lottie/laralari.json",
    "assets/lottie/jakajaki.json"
  ];


 @override
  void initState() {
    super.initState();

  }



updateIndex(){
    if(currentIndex <2) {
      setState(() {
      currentIndex++;
      });
    }else {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginOptionsPage()));
    }



}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
      child: Stack(
        children: [

          
          _buildFeaturesShowingPage(imagePath: imagePathList[currentIndex], activeIndex: currentIndex, context: context),
        
        ],
      ),
    ));
  }

  _buildSplashScreen() {
    return Container(
      height: double.maxFinite,
      width: double.maxFinite,
      decoration: BoxDecoration(color: ColorManager.thirdColor),
      child: Stack(children: [
        Align(
            alignment: Alignment.center,
            child: SvgPicture.asset("assets/images/bachelorspoint.svg",
                height: 150.w, width: 150.w)),
        Positioned(
            bottom: 60.h,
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

  _buildFeaturesShowingPage(
      {
        required String imagePath,
        required activeIndex,
      required BuildContext context}) {
    return Container(
      height: double.maxFinite,
      width: double.maxFinite,
      color: Theme.of(context).canvasColor,
      child: Column(
        children: [
          // SizedBox(height: 60.h),
          const Spacer(),
          Animate(
            child: Lottie.asset(
              imagePath,
              height: 300.w,
              width: 300.w,
            ),
          ).animate().fade().scale(),
          const Spacer(),

          activeIndex == 0
          ? BuildAnimatedText(text: textList[activeIndex]):Container(),
          activeIndex == 1
          ? BuildAnimatedText(text: textList[activeIndex]):Container(),  
          activeIndex == 2?
          BuildAnimatedText(text: textList[activeIndex]) : Container(),

          
          const Spacer(),
          AnimatedSmoothIndicator(
            activeIndex: activeIndex,
            count: 3,
            effect: const ExpandingDotsEffect(
              dotColor: Colors.white,
              activeDotColor: ColorManager.secondary
            ),
          ),

          // SizedBox(height: 30.h)
          const Spacer(),
          InkWell(
            onTap: updateIndex,
            child:
          buildPrimaryButtonNoAnimation(title: "Next", startLoading: false),),
          SizedBox(height: 20.h),
        ],
      ),
    );
  }

  _animatedText_1({required String text}) {
    return AnimatedTextKit(isRepeatingAnimation: false, animatedTexts: [
      TypewriterAnimatedText(
        text,
        
        speed: const Duration(milliseconds: 130),
        cursor: ".",
        curve: Curves.bounceInOut,
        textAlign: TextAlign.center,
        textStyle: textThemeCustom.bodyLarge
            ?.copyWith(color: ColorManager.secondary),
      ),
    ]);
  }

}

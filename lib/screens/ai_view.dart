import 'dart:convert';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:bachelorspoint/config/app_theme.dart';
import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/models/ai_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounce/flutter_bounce.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter/services.dart';

class AiView extends StatefulWidget {
  const AiView({super.key});

  @override
  State<AiView> createState() => _AiViewState();
}

class _AiViewState extends State<AiView> {

  AiModel? model;

  bool isOnResponseStage = false;
  List _responseList = [];
  List<String> _defaultResponseList = [
    "Suggest me, Top 10 healthy foods",
    "Daily food plan to be healthy person",
    "Exercise that help to reduce stress",
    "How to be mentally strong?"
  ];

  List<String> testPromt = [
    "Give me some recepies neame"
  ];
  
  sendRequest()async{
    //Load json
    String jsonString = await rootBundle.loadString("assets/ai_jsons/top_10_healthy_foods.json");
    Map<String,dynamic> json = jsonDecode(jsonString);

    setState(() {
      model = AiModel.fromJson(json);
    });
  }

  updateIsOnResponseStage(){
    setState(() {
      isOnResponseStage = !isOnResponseStage;
    });
  }

  comingSoon(){
    Fluttertoast.showToast(msg: "Coming soon...");
  }

  @override
  Widget build(BuildContext context) {

    double height = MediaQuery.of(context).size.height;
    double textBoxHeight = height / 9.5;

    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
        child: SingleChildScrollView(
          child: Column(
            children: [

              isOnResponseStage
              ? LinearProgressIndicator()
              : Container(),
              SizedBox(height: 10.h),
                        
              
              SizedBox(
                height:  height - (textBoxHeight * 2),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    
                    Container(
                      height: 50.w, 
                      width: 50.w,
                      decoration: BoxDecoration(
                        color: ColorManager.primary,
                        borderRadius: BorderRadius.circular(25.w)
                      ),
                      child: Center(child: Icon(Icons.auto_awesome, size: 30.sp, color: Colors.white)),
                    ),
                    SizedBox(height: 20.h),
                    _buildDefaultPromtDotWithTitle(
                      onPressed: () {
                        comingSoon();
                      },
                      dotColor: ColorManager.primary, index: 3),
                    SizedBox(height: 10.h),
                    _buildDefaultPromtDotWithTitle(
                      onPressed: () {
                        comingSoon();
                      },
                      dotColor: ColorManager.primary, index: 2),
                            
                            
                    SizedBox(height: 20.h),
                    Container(
                      height: 50.w, 
                      width: 50.w,
                      decoration: BoxDecoration(
                        color: ColorManager.secondary,
                        borderRadius: BorderRadius.circular(25.w)
                      ),
                      child: Center(child: Icon(Icons.auto_awesome, size: 30.sp, color: Colors.white)),
                    ),
                    SizedBox(height: 20.h),
                    _buildDefaultPromtDotWithTitle(
                      onPressed: () {
                        comingSoon();
                      },
                      dotColor: ColorManager.secondary, index: 1),
                    SizedBox(height: 10.h),
                    _buildDefaultPromtDotWithTitle(
                      onPressed: () {
                        comingSoon();
                      },
                      dotColor: ColorManager.secondary, index: 0),
                    
                  ],
              ),
              ),
      
//! Ask AI         
              Container(
                height: textBoxHeight,
                padding: EdgeInsets.only(top: 15.h, bottom: 15.h, left: 15.w, right: 10.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(5.w), topRight: Radius.circular(5.w)) 
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                  Container(
                    height: 40.h,
                    width: MediaQuery.of(context).size.width - 80.w,
                    child: Center(
                      child: TextField(
                      
                        decoration: InputDecoration(
                          hintText: "Ask me anything...",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20.w)
                          )
                        ),
                      ),
                    ),
                  ),
                
                Container(
                  child: IconButton(onPressed: () async{
                    FocusScope.of(context).unfocus();
                      comingSoon();
                  }, icon: Icon(FontAwesomeIcons.paperPlane)),
                ),
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),

    );
  }

_buildResponseSection(){
  return Padding(
    padding: EdgeInsets.all(10.w),
    child: Container(
      width: double.maxFinite,
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.w)
      ),
      child: 
      model == null
      ? Container()
      : Column(
        children: [
          AnimatedTextKit(
            isRepeatingAnimation: true,
            totalRepeatCount: 1,
            animatedTexts: [
            TypewriterAnimatedText(
            model!.title,
            textStyle: textThemeCustom.labelLarge?.copyWith(color: Colors.black),
            speed: const Duration(milliseconds: 100),
            cursor: '.',
            ),

            TypewriterAnimatedText(
            model!.introduction,
            textStyle: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
            ),
            speed: const Duration(milliseconds: 100),
            cursor: '.',
            ),

        

          ]),
          
    
        ],
      )
    ),
  );
}

  _buildDefaultPromtDotWithTitle({required Color dotColor, required int index, required Function() onPressed}){
    return Bounce(
      onPressed: onPressed,
      duration: const Duration(milliseconds: 200),
      child: Container(
        padding: EdgeInsets.all(10.w),
        decoration: BoxDecoration(
          color: ColorManager.transparent,
          borderRadius: BorderRadius.circular(40.w)
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 10.w,
              width: 10.w,
              decoration: BoxDecoration(
                color: dotColor,
                borderRadius: BorderRadius.circular(20.w)
              ),
            ),
            SizedBox(width: 10.w),
            Text(_defaultResponseList[index])
          ],
        ),
      ),
    );
  }
}
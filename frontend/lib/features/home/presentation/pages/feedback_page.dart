import 'package:bachelorspoint/config/app_theme.dart';
import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/core/widgets/submit_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounce/flutter_bounce.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';

class FeedbackPage extends StatefulWidget {
  const FeedbackPage({super.key});

  @override
  State<FeedbackPage> createState() => _FeedbackPageState();
}

class _FeedbackPageState extends State<FeedbackPage> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();

  final emailController = TextEditingController();

  final descriptionController = TextEditingController();

  bool startLoading = false;



  void updateStartLoading(){
    setState(() {
      startLoading = !startLoading;
    });
  }


@override
  void dispose() {
    super.dispose();

    nameController.dispose();
    emailController.dispose();
    descriptionController.dispose();

  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorManager.thirdColor,
        leading:  IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back_ios))),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildTitleText(title: "Help or\nFeedBack"),
              SizedBox(height: 20.h),
              const Text(
                  "Need help? or want to give us some feedback? \n We love feedback!"),
              SizedBox(height: 30.h),
              Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      buildTextFormField(
                          title: "Your Name", controller: nameController, prefixIcon: Icons.person_outline_outlined),
                      SizedBox(height: 20.h),
                      buildTextFormField(
                          title: "Your Email", controller: emailController, prefixIcon: Icons.email_outlined),
                      SizedBox(height: 20.h),
                      buildFeedBackTextField(),
                    ],
                  )),
              SizedBox(height: 20.h),
              Bounce(
                onPressed: () {
                  //make functionality to submit this information to firebase collection name as [ help/feedback ]
                },
                duration: const Duration(milliseconds: 300),
                child: 
                SubmitBtnWidget(
                  title: "Submit",
                  color: Colors.black, onPressed: ()async{

                    FocusScope.of(context).unfocus();
                    
                    updateStartLoading();
                    await Future.delayed(const Duration(seconds: 2));
                    updateStartLoading();

                    Fluttertoast.showToast(msg: "Success");

                    if(context.mounted){
                        Navigator.pop(context);
                    }
                    
                  }, height: 40.h, width: double.maxFinite, startLoading: startLoading))

            ],
          ),
        ),
      ),
    );
  }

  SizedBox buildTextFormField(
      {required String title, required TextEditingController controller, required IconData prefixIcon}) {
    return SizedBox(
      height: 50.w,
      width: double.maxFinite,
      child: TextFormField(
        controller: controller,
        decoration:  InputDecoration(
          labelText: title,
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
          
        ),
   
      ),
    );
  }

  SizedBox buildFeedBackTextField() {
    return SizedBox(
      width: double.maxFinite,
      child: TextFormField(
        maxLines: null,
        minLines: 5,
        keyboardType: TextInputType.multiline,
        controller: descriptionController,
        decoration: 


         InputDecoration(
          labelText: "Details",
          labelStyle: const TextStyle(),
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
          suffix: Icon(Icons.question_mark,  color: Colors.black.withValues(alpha: 0.5)),
          
        ),
   
      ),
    );
  }

Text buildTitleText({required String title, Color? color, double? fontsize}) {
  return Text(
    title,
    style: textThemeCustom.headlineLarge
        ?.copyWith(color: color ?? Colors.black, fontSize: fontsize ?? 33.sp),
  );
}
}

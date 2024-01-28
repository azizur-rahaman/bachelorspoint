import 'package:bachelorspoint/config/app_theme.dart';
import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/porviders/mess_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:syncfusion_flutter_charts/sparkcharts.dart';

const PROFILE_CIRCLE_AVATAR = "https://yt3.googleusercontent.com/ytc/AIf8zZScUXLv7bt13CTq64XgWmqc5Zr6wfj9bhRiaypLbg=s900-c-k-c0x00ffffff-no-rj";
class MessFoundView extends StatelessWidget {
  const MessFoundView({super.key});

  @override
  Widget build(BuildContext context) {
    final _messProvider = context.watch<MessProvider>();

    return Scaffold(
      appBar: AppBar(
        leading: Icon(FontAwesomeIcons.bars),
        backgroundColor: ColorManager.thirdColor,
       
        actions: [
          Icon(FontAwesomeIcons.bell),
          SizedBox(width: 20.w),
          FaIcon(FontAwesomeIcons.message),
          SizedBox(width: 20.w),
          ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(20.w),
            child: Column(
              children: [
                _buildMessInfoAndDetails(messProvider: _messProvider),
                SizedBox(height: 20),
                _buildMealRateChart(messProvider: _messProvider),
              ],
            ),
          ),
        ),
      ),
    );

  }

  _buildMessInfoAndDetails({required messProvider}){
    return Container(
      height: 290.h,
      width: double.maxFinite,
      padding: EdgeInsets.all(15.w),
      decoration: BoxDecoration(
        color: ColorManager.thirdColorDark,
        borderRadius: BorderRadius.circular(20.w)
      ),

      child: Column(
          children: [
            _buildMessTitleInfoBar(messName: messProvider.messModel.name),
            SizedBox(height: 10.h),

            _buildMessInfoIconAndLevelContainer(icon: Icons.paid, title: "Balance", currentBalance: "0.00"),
            _buildMessInfoIconAndLevelContainer(icon: Icons.paid, title: "Total Deposit", currentBalance: "0.00"),
            _buildMessInfoIconAndLevelContainer(icon: Icons.paid, title: "Total Bazar", currentBalance: "0.00"),
            _buildMessInfoIconAndLevelContainer(icon: Icons.paid, title: "Total Meal", currentBalance: "0.00"),
            _buildMessInfoIconAndLevelContainer(icon: Icons.paid, title: "Total Meal Cost", currentBalance: "0.00"),
            _buildMessInfoIconAndLevelContainer(icon: Icons.paid, title: "Meal Rate", currentBalance: "0.00"),
            _buildMessInfoIconAndLevelContainer(icon: Icons.paid, title: "Other Cost Per Person", currentBalance: "0.00"),

          ],
      ),

    );
  }

  _buildMealRateChart({required messProvider}){
    return Container(
      height: 220.h,
      width: double.maxFinite,
      padding: EdgeInsets.only(top: 15.h, bottom: 0),
      decoration: BoxDecoration(
        color: ColorManager.thirdColorDark,
        borderRadius: BorderRadius.circular(20.w)
      ),

      child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Personal Info", style: textThemeCustom.labelLarge),

           Container(
            padding: EdgeInsets.only(top: 20.h, left: 15.w, right: 15.w, bottom: 15.h),
            decoration: BoxDecoration(
              color: Color.fromARGB(255, 53, 149, 191),
              borderRadius: BorderRadius.circular(20.w)
            ),
            child: Column(
              children: [
                 // First two
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildPersonalInfoBox(),
                SizedBox(width: 10.w),
                _buildPersonalInfoBox(),
              ]),
              
              SizedBox(height: 10.h),
              Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildPersonalInfoBox(),
                SizedBox(width: 10.w),
                _buildPersonalInfoBox(),
              ])
              ],
            ),
           ),
          ],
      ),

    );
  }






  _buildMessTitleInfoBar({String? messImageUrl, required String messName}){
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(height: 30.h),
            Center(child: SizedBox(
              height: 30.h,
              width: 30.h,
              child: CircleAvatar(
                backgroundImage: NetworkImage(messImageUrl ?? PROFILE_CIRCLE_AVATAR),
              ),
            )),
            SizedBox(width: 10.w),
        Text(messName, style: textThemeCustom.headlineSmall?.copyWith(color: Colors.black)),
      ],
    );
  }

  _buildMessInfoIconAndLevelContainer({required IconData icon, required String title, required var currentBalance}){
    

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        

        SizedBox(height: 30.h,),
            
           
            SizedBox(
              width: 230.w,
              height: 40,
              child: ListTile(title: Text(title),
              leading: Icon(icon, size: 30),
              
              )),

              Text(": $currentBalance"),
      ],
    );
  }





// widgets

_buildPersonalInfoBox(){
  return Container(
    height: 90,
    width: 140.w,
padding: EdgeInsets.all(10.w),
    decoration: BoxDecoration(
      color: ColorManager.thirdColor,
      borderRadius: BorderRadius.circular(10.w)
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Meal", style: textThemeCustom.titleMedium?.copyWith(fontSize: 14.sp, color: Colors.black45)),
            Icon(Icons.food_bank)
          ],
        ),
       
        Text("24", style: textThemeCustom.bodyMedium)
      ],
    ),
  );
}
}
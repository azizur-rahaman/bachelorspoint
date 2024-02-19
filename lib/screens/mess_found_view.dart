import 'package:bachelorspoint/config/app_theme.dart';
import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/porviders/mess_provider.dart';
import 'package:bachelorspoint/porviders/personal_info_provider.dart';
import 'package:bachelorspoint/resources/firestore_methods.dart';
import 'package:bachelorspoint/screens/notification_view.dart';
import 'package:bachelorspoint/utils/icon_data.dart';
import 'package:bachelorspoint/widgets/submit_btn.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

const PROFILE_CIRCLE_AVATAR = "https://yt3.googleusercontent.com/ytc/AIf8zZScUXLv7bt13CTq64XgWmqc5Zr6wfj9bhRiaypLbg=s900-c-k-c0x00ffffff-no-rj";


class MessFoundView extends StatefulWidget {
  const MessFoundView({super.key});

  @override
  State<MessFoundView> createState() => _MessFoundViewState();
}

class _MessFoundViewState extends State<MessFoundView> {

  bool startOffMealBtnLoading = false;

  updateOffMealBtnLoading(){
    setState(() {
      startOffMealBtnLoading = !startOffMealBtnLoading;
    });
  }

  @override
  Widget build(BuildContext context) {
    final messProvider = context.watch<MessProvider>();
    final personalInfoProvider = context.watch<PersonalInfoProvider>();
      

    // Mess Balance Info Calculation
    var messName = messProvider.messModel.name;
    var mBalance = messProvider.messModel.totalDeposit - messProvider.messModel.totalBazar;
    var mTotalDeposit = messProvider.messModel.totalDeposit;
    var mTotalBazar = messProvider.messModel.totalBazar;
    var mTotalMeal = messProvider.messModel.totalMeal;
    var mR = mTotalBazar / mTotalMeal;
    var mMealRate = mR.runtimeType == double || mR.runtimeType == int ? (mTotalBazar / mTotalMeal) : 0.00;
     
    // Personal Info Calculation
    var pMeal = personalInfoProvider.currentUserInfo.meal;
    var pDeposit = personalInfoProvider.currentUserInfo.deposit;
    var pCost = (pMeal != null) ? (pMeal * mMealRate) : 0;
    var pBalance = (pDeposit??0) - pCost;

    
    return Scaffold(
      appBar: AppBar(
      
        backgroundColor: ColorManager.thirdColor,
       
        actions: [
          messProvider.messModel.messId.isEmpty?
          Container():
          FirebaseFirestore.instance.collection('messList').doc(messProvider.messModel.messId).collection("userRequest").id.isEmpty
          ? Container()
          :
          StreamBuilder(stream: FirebaseFirestore.instance.collection('messList').doc(messProvider.messModel.messId).collection("userRequest").snapshots() , builder: (_, snapshot){
            
            if(snapshot.data == null || snapshot.data?.docs.length == 0){
                return IconButton(      
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => NotificationView(messId: messProvider.messModel.messId, adminUserId: messProvider.messModel.manager[0])));
                },
            
              icon: const Icon(FontAwesomeIcons.bell));
            }else {
                return Badge(
                label: Text("${snapshot.data!.docs.length}", style: TextStyle(fontSize: 13.sp, color: Colors.white),),
                largeSize: 21.sp,
                child: IconButton(      
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => NotificationView(messId: messProvider.messModel.messId, adminUserId: messProvider.messModel.manager[0])));
                  },
                
                  icon: const Icon(FontAwesomeIcons.bell)),
              );
          
            }
            
          
          
          }),
          
          SizedBox(width: 20.w),
          IconButton(
            onPressed: () {
              Fluttertoast.showToast(msg: "Coming Soon...");
            },
            icon: const FaIcon(FontAwesomeIcons.message)),
          SizedBox(width: 20.w),
          ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(20.w),
            child: Column(
              children: [
                _buildMessInfoAndDetails(messName: messName, mBalance: mBalance, mTotalDeposit: mTotalDeposit, mTotalBazar: mTotalBazar, mTotalMeal: mTotalMeal, mMealRate: mMealRate),
                const SizedBox(height: 20),
                _buildTodayTotalMeal(messProvider: messProvider),
                SizedBox(height: 20.h),
                _buildPersonalInfoArea(personalInfoProvider: personalInfoProvider, meal: pMeal, pDeposit: pDeposit, pBalance: pBalance, pCost: pCost),
              ],
            ),
          ),
        ),
      ),
    );

  }

  _buildMessInfoAndDetails({required String messName, required var mBalance, required var mTotalDeposit, required var mTotalBazar, required var mTotalMeal, required var mMealRate}){
    return Container(
      height: 270.h,
      width: double.maxFinite,
      padding: EdgeInsets.all(15.w),
      decoration: BoxDecoration(
        color: ColorManager.thirdColorDark,
        borderRadius: BorderRadius.circular(20.w)
      ),

      child: Column(
          children: [
            _buildMessTitleInfoBar(messName: messName),
            SizedBox(height: 10.h),

            _buildMessInfoIconAndLevelContainer(icon: AppIconData.balance, title: "Balance", currentBalance: mBalance),
            _buildMessInfoIconAndLevelContainer(icon: AppIconData.deposit, title: "Total Deposit", currentBalance: mTotalDeposit),
            _buildMessInfoIconAndLevelContainer(icon: AppIconData.shopping, title: "Total Bazar", currentBalance: mTotalBazar),
            _buildMessInfoIconAndLevelContainer(icon: AppIconData.meal, title: "Total Meal", currentBalance: mTotalMeal),
            // _buildMessInfoIconAndLevelContainer(icon: AppIconData.cost, title: "Total Meal Cost", currentBalance: "0.00"),
            _buildMessInfoIconAndLevelContainer(icon: AppIconData.rate, title: "Meal Rate", currentBalance: mMealRate),
            // _buildMessInfoIconAndLevelContainer(icon: AppIconData.other, title: "Other Cost Per Person", currentBalance: "0.00"),

          ],
      ),

    );
  }

  _buildTodayTotalMeal({required messProvider}){
    return Container(
      height: 190.h,
      width: double.maxFinite,
      padding: EdgeInsets.only(top: 15.h, bottom: 0, left: 15.w, right: 15.w),
      decoration: BoxDecoration(
        color: ColorManager.thirdColorDark,
        borderRadius: BorderRadius.circular(20.w)
      ),

      child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text("Now Total Meal", style: textThemeCustom.labelLarge?.copyWith(color: Colors.black)),
            SizedBox(height: 20.h),
            Container(
              height: 70.h,
              width: 70.h,
              decoration: BoxDecoration(
                color: ColorManager.secondary,
                borderRadius: BorderRadius.circular(100.w),
              ),
              child: Center(
                // members list can be empty
                child: Text((messProvider.messModel.members.isEmpty? '1' : messProvider.messModel.members.length + 1).toString(), style: textThemeCustom.headlineLarge?.copyWith(color: Colors.white)),
              ),
            ),
          SizedBox(height: 10.h),
          SubmitBtnWidget(
            onPressed: () async{
              updateOffMealBtnLoading();
              // await FireStoreMethods().addOffMeal(offMeal: 1, context: context);
              Fluttertoast.showToast(msg: "Coming soon");
              updateOffMealBtnLoading();
            },
            title: "Off Meal", 
            color: Colors.black,height: 45.h, width: double.maxFinite, startLoading: startOffMealBtnLoading),
          ],
      ),

    );
  }

  _buildPersonalInfoArea({required personalInfoProvider, required var meal, required var pDeposit, required var pBalance, required var pCost}){
    
    return Container(
      height: 270.h,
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
                _buildPersonalInfoBox(title: "Meal", icon: AppIconData.meal, data: meal ?? "0.00"),
                SizedBox(width: 10.w),
                _buildPersonalInfoBox(title: "Deposit", icon: AppIconData.deposit, data: pDeposit?? "0.00"),
              ]),
              
              SizedBox(height: 10.h),
              Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildPersonalInfoBox(title: "Cost", icon: AppIconData.cost, data: pCost?? "0.00"),
                SizedBox(width: 10.w),
                _buildPersonalInfoBox(title: "Balance", icon: AppIconData.balance, data: pBalance ?? 0.00),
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
              width: 210.w,
              height: 40,
              child: ListTile(title: Text(title),
              leading: Icon(icon, size: 30),
              
              
              )),

              Text(": ${currentBalance.runtimeType == double? currentBalance.toStringAsFixed(2) : currentBalance}"),
      ],
    );
  }

// widgets
_buildPersonalInfoBox({required String title, required IconData icon, required var data}){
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
            Text(title, style: textThemeCustom.titleMedium?.copyWith(fontSize: 14.sp, color: Colors.black45)),
            Icon(icon)
          ],
        ),
       
        Text(
          data.runtimeType == double? data.toStringAsFixed(2) : data.toString(), style: textThemeCustom.bodyMedium,
          overflow: TextOverflow.ellipsis)
      ],
    ),
  );
}
}
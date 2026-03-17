import 'package:bachelorspoint/config/app_theme.dart';
import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/features/auth/presentation/providers/auth_provider.dart';
import 'package:bachelorspoint/features/mess/presentation/providers/mess_provider.dart';
import 'package:bachelorspoint/features/notifications/presentation/pages/notification_page.dart';
import 'package:bachelorspoint/core/constants/app_icons.dart';
import 'package:bachelorspoint/core/widgets/submit_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

const profileCircleAvatar =
    "https://yt3.googleusercontent.com/ytc/AIf8zZScUXLv7bt13CTq64XgWmqc5Zr6wfj9bhRiaypLbg=s900-c-k-c0x00ffffff-no-rj";

class MessDetailsPage extends StatefulWidget {
  const MessDetailsPage({super.key});

  @override
  State<MessDetailsPage> createState() => _MessDetailsPageState();
}

class _MessDetailsPageState extends State<MessDetailsPage> {
  bool startOffMealBtnLoading = false;

  void updateOffMealBtnLoading() {
    setState(() {
      startOffMealBtnLoading = !startOffMealBtnLoading;
    });
  }

  @override
  Widget build(BuildContext context) {
    final messProvider = context.watch<MessProvider>();
    final authProvider = context.watch<AuthProvider>();

    if (messProvider.mess == null || authProvider.user == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final mess = messProvider.mess!;

    // Mess Balance Info Calculation
    var messName = mess.name;
    var mBalance = mess.totalDeposit - mess.totalBazar;
    var mTotalDeposit = mess.totalDeposit;
    var mTotalBazar = mess.totalBazar;
    var mTotalMeal = mess.totalMeal;
    var mMealRate = mTotalMeal > 0 ? (mTotalBazar / mTotalMeal) : 0.0;

    // Personal Info (Placeholders for now)
    var pMeal = 0.0;
    var pDeposit = 0.0;
    var pCost = 0.0;
    var pBalance = 0.0;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorManager.thirdColor,
        actions: [
          IconButton(
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => NotificationPage(
                            messId: mess.messId,
                            adminUserId: mess.managers.isNotEmpty
                                ? mess.managers[0]
                                : '')));
              },
              icon: const FaIcon(FontAwesomeIcons.bell)),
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
                _buildMessInfoAndDetails(
                    messName: messName,
                    mBalance: mBalance,
                    mTotalDeposit: mTotalDeposit,
                    mTotalBazar: mTotalBazar,
                    mTotalMeal: mTotalMeal,
                    mMealRate: mMealRate),
                const SizedBox(height: 20),
                _buildTodayTotalMeal(messProvider: messProvider),
                SizedBox(height: 20.h),
                _buildPersonalInfoArea(
                    meal: pMeal,
                    pDeposit: pDeposit,
                    pBalance: pBalance,
                    pCost: pCost),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMessInfoAndDetails(
      {required String messName,
      required dynamic mBalance,
      required dynamic mTotalDeposit,
      required dynamic mTotalBazar,
      required dynamic mTotalMeal,
      required dynamic mMealRate}) {
    return Container(
      height: 270.h,
      width: double.maxFinite,
      padding: EdgeInsets.all(15.w),
      decoration: BoxDecoration(
          color: ColorManager.thirdColorDark,
          borderRadius: BorderRadius.circular(20.w)),
      child: Column(
        children: [
          _buildMessTitleInfoBar(messName: messName),
          SizedBox(height: 10.h),
          _buildMessInfoIconAndLevelContainer(
              icon: AppIconData.balance, title: "Balance", currentBalance: mBalance),
          _buildMessInfoIconAndLevelContainer(
              icon: AppIconData.deposit,
              title: "Total Deposit",
              currentBalance: mTotalDeposit),
          _buildMessInfoIconAndLevelContainer(
              icon: AppIconData.shopping,
              title: "Total Bazar",
              currentBalance: mTotalBazar),
          _buildMessInfoIconAndLevelContainer(
              icon: AppIconData.meal, title: "Total Meal", currentBalance: mTotalMeal),
          _buildMessInfoIconAndLevelContainer(
              icon: AppIconData.rate, title: "Meal Rate", currentBalance: mMealRate),
        ],
      ),
    );
  }

  Widget _buildTodayTotalMeal({required MessProvider messProvider}) {
    return Container(
      height: 190.h,
      width: double.maxFinite,
      padding: EdgeInsets.only(top: 15.h, bottom: 0, left: 15.w, right: 15.w),
      decoration: BoxDecoration(
          color: ColorManager.thirdColorDark,
          borderRadius: BorderRadius.circular(20.w)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text("Now Total Meal",
              style: textThemeCustom.labelLarge?.copyWith(color: Colors.black)),
          SizedBox(height: 20.h),
          Container(
            height: 70.h,
            width: 70.h,
            decoration: BoxDecoration(
              color: ColorManager.secondary,
              borderRadius: BorderRadius.circular(100.w),
            ),
            child: Center(
              child: Text(
                  (messProvider.mess?.members.isEmpty ?? true
                      ? '1'
                      : (messProvider.mess!.members.length + 1).toString()),
                  style: textThemeCustom.headlineLarge
                      ?.copyWith(color: Colors.white)),
            ),
          ),
          SizedBox(height: 10.h),
          SubmitBtnWidget(
              onPressed: () async {
                updateOffMealBtnLoading();
                Fluttertoast.showToast(msg: "Coming soon");
                updateOffMealBtnLoading();
              },
              title: "Off Meal",
              color: Colors.black,
              height: 45.h,
              width: double.maxFinite,
              startLoading: startOffMealBtnLoading),
        ],
      ),
    );
  }

  Widget _buildPersonalInfoArea(
      {required dynamic meal,
      required dynamic pDeposit,
      required dynamic pBalance,
      required dynamic pCost}) {
    return Container(
      height: 270.h,
      width: double.maxFinite,
      padding: EdgeInsets.only(top: 15.h, bottom: 0),
      decoration: BoxDecoration(
          color: ColorManager.thirdColorDark,
          borderRadius: BorderRadius.circular(20.w)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("Personal Info", style: textThemeCustom.labelLarge),
          Container(
            padding:
                EdgeInsets.only(top: 20.h, left: 15.w, right: 15.w, bottom: 15.h),
            decoration: BoxDecoration(
                color: const Color.fromARGB(255, 53, 149, 191),
                borderRadius: BorderRadius.circular(20.w)),
            child: Column(
              children: [
                // First two
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  _buildPersonalInfoBox(
                      title: "Meal", icon: AppIconData.meal, data: meal),
                  SizedBox(width: 10.w),
                  _buildPersonalInfoBox(
                      title: "Deposit", icon: AppIconData.deposit, data: pDeposit),
                ]),

                SizedBox(height: 10.h),
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  _buildPersonalInfoBox(
                      title: "Cost", icon: AppIconData.cost, data: pCost),
                  SizedBox(width: 10.w),
                  _buildPersonalInfoBox(
                      title: "Balance", icon: AppIconData.balance, data: pBalance),
                ])
              ],
            ),
          ),
        ],
      ),
    );
  }

  Row _buildMessTitleInfoBar({String? messImageUrl, required String messName}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(height: 30.h),
        Center(
            child: SizedBox(
          height: 30.h,
          width: 30.h,
          child: CircleAvatar(
            backgroundImage: NetworkImage(messImageUrl ?? profileCircleAvatar),
          ),
        )),
        SizedBox(width: 10.w),
        Text(messName,
            style: textThemeCustom.headlineSmall?.copyWith(color: Colors.black)),
      ],
    );
  }

  Row _buildMessInfoIconAndLevelContainer(
      {required IconData icon,
      required String title,
      required dynamic currentBalance}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SizedBox(
          height: 30.h,
        ),
        SizedBox(
            width: 210.w,
            height: 40,
            child: ListTile(
              title: Text(title),
              leading: Icon(icon, size: 30),
            )),
        Text(
            ": ${currentBalance.runtimeType == double ? currentBalance.toStringAsFixed(2) : currentBalance}"),
      ],
    );
  }

// widgets
  Widget _buildPersonalInfoBox(
      {required String title, required IconData icon, required dynamic data}) {
    return Container(
      height: 90,
      width: 140.w,
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
          color: ColorManager.thirdColor,
          borderRadius: BorderRadius.circular(10.w)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title,
                  style: textThemeCustom.titleMedium
                      ?.copyWith(fontSize: 14.sp, color: Colors.black45)),
              Icon(icon)
            ],
          ),
          Text(data.runtimeType == double ? data.toStringAsFixed(2) : data.toString(),
              style: textThemeCustom.bodyMedium, overflow: TextOverflow.ellipsis)
        ],
      ),
    );
  }
}
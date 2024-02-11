import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/porviders/mess_provider.dart';
import 'package:bachelorspoint/porviders/user_provider.dart';
import 'package:bachelorspoint/resources/auth_methods.dart';
import 'package:bachelorspoint/resources/init_data.dart';
import 'package:bachelorspoint/screens/mess_found_view.dart';
import 'package:bachelorspoint/screens/notification_view.dart';
import 'package:bachelorspoint/utils/place_holders.dart';
import 'package:bachelorspoint/widgets/no_mess_found.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

class DashboardView extends StatefulWidget {
  DashboardView({super.key, required this.isDataLoading});
  
  bool isDataLoading;

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {



  @override
  Widget build(BuildContext context) {

    final _userProvider = context.watch<UserProvider>();
    final messProvider = context.watch<MessProvider>();

 
    return Scaffold(
      body: 
      widget.isDataLoading
      ? _placeHolder()
      : _userProvider.user.messId != null
      ? MessFoundView()
      : NoMessFoundWidget()
      
    );


  }

  _placeHolder(){

    return Center(
      child: LoadingAnimationWidget.horizontalRotatingDots(color: ColorManager.secondary, size: 50.sp),
    );

  
  }
}
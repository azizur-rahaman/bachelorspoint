import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/porviders/user_provider.dart';
import 'package:bachelorspoint/screens/mess_found_view.dart';
import 'package:bachelorspoint/widgets/no_mess_found.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:provider/provider.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key, required this.isDataLoading});
  
  final bool isDataLoading;


  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {



  @override
  Widget build(BuildContext context) {

    final userProvider = context.watch<UserProvider>();

 
    return Scaffold(
      body: 
      widget.isDataLoading
      ? _placeHolder()
      : userProvider.user.messId != null
      ? MessFoundView()
      : NoMessFoundWidget()
      
    );


  }

  Center _placeHolder(){

    return Center(
      child: LoadingAnimationWidget.horizontalRotatingDots(color: ColorManager.secondary, size: 50.sp),
    );

  
  }
}
import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/features/auth/presentation/providers/auth_provider.dart';
import 'package:bachelorspoint/features/mess/presentation/pages/mess_details_page.dart';
import 'package:bachelorspoint/features/mess/presentation/widgets/no_mess_found_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:provider/provider.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key, required this.isDataLoading});
  
  final bool isDataLoading;

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();

    return Scaffold(
      body: widget.isDataLoading
          ? _placeHolder()
          : authProvider.user?.messId != null
              ? const MessDetailsPage()
              : const NoMessFoundWidget(),
    );
  }

  Center _placeHolder(){

    return Center(
      child: LoadingAnimationWidget.horizontalRotatingDots(color: ColorManager.secondary, size: 50.sp),
    );

  
  }
}
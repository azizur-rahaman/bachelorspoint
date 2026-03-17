import 'package:bachelorspoint/config/app_theme.dart';
import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/features/auth/presentation/providers/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage(
      {super.key, required this.messId, required this.adminUserId});

  final String messId;
  final String adminUserId;

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  bool isStartLoading = false;

  void updateIsStartLoading() {
    setState(() {
      isStartLoading = !isStartLoading;
    });
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final currentUser = authProvider.user;

    return Scaffold(
        appBar: _buildAppBar(context),
        body: Column(
          children: [
            if (isStartLoading) const LinearProgressIndicator(),
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(20.w),
                child: currentUser?.id != widget.adminUserId
                    ? Center(
                        child: Text("Admin can see all of the request",
                            textAlign: TextAlign.center,
                            style: textThemeCustom.bodyMedium))
                    : const Center(
                        child: Text("Notifications are coming soon!",
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.black))),
              ),
            ),
          ],
        ));
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back_ios, size: 24.sp)),
      backgroundColor: ColorManager.thirdColor,
      title: Text("Notifications",
          style: textThemeCustom.bodySmall?.copyWith(
              fontWeight: FontWeight.bold, color: Colors.black)),
    );
  }
}
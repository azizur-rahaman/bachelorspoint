import 'package:bachelorspoint/porviders/mess_provider.dart';
import 'package:bachelorspoint/porviders/user_provider.dart';
import 'package:bachelorspoint/screens/mess_found_view.dart';
import 'package:bachelorspoint/widgets/no_mess_found.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {

    final _provider = context.watch<UserProvider>();
    final messProvider = context.watch<MessProvider>();
    
    return 
    messProvider.messModel.name.isNotEmpty
    ? MessFoundView()
    : NoMessFoundWidget();

  }




}
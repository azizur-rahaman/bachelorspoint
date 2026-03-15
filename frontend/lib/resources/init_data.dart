import 'package:bachelorspoint/porviders/mess_provider.dart';
import 'package:flutter/material.dart';
import 'package:bachelorspoint/porviders/personal_info_provider.dart';
import 'package:bachelorspoint/porviders/user_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';

class InitData{
  
  static void init({required BuildContext context}){
    
    if(FirebaseAuth.instance.currentUser != null){
      UserProvider user = Provider.of<UserProvider>(context, listen: false);
      user.refreshUser();
      MessProvider messProvider = Provider.of<MessProvider>(context, listen: false);
      messProvider.refreshMessModel();

      PersonalInfoProvider personalInfoProvider = Provider.of<PersonalInfoProvider>(context, listen: false);
      personalInfoProvider.refreshMessModel();
    }

  }
}
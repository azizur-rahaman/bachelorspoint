import 'package:bachelorspoint/porviders/mess_provider.dart';
import 'package:bachelorspoint/porviders/personal_info_provider.dart';
import 'package:bachelorspoint/porviders/user_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';

class InitData{
  
  static init({required context}){
    
    if(FirebaseAuth.instance.currentUser != null){
      UserProvider _user = Provider.of<UserProvider>(context, listen: false);
      _user.refreshUser();
      MessProvider _messProvider = Provider.of<MessProvider>(context, listen: false);
      _messProvider.refreshMessModel();

      PersonalInfoProvider _personalInfoProvider = Provider.of<PersonalInfoProvider>(context, listen: false);
      _personalInfoProvider.refreshMessModel();
    }

  }
}
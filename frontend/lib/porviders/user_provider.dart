import 'package:bachelorspoint/models/user_model.dart';
import 'package:bachelorspoint/resources/auth_methods.dart';
import 'package:flutter/cupertino.dart';

class UserProvider with ChangeNotifier {
  UserModel _user = UserModel(name: '', email: '');

  UserModel get user => _user;
  
  set makeNull(dynamic data){
    _user = UserModel(name: '', email: '');

  }


  Future<void> refreshUser() async{
    _user = await AuthMethods().getUserDetails();    
    notifyListeners();
  }

}
import 'package:bachelorspoint/resources/init_data.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class LoginProvider with ChangeNotifier {
  bool startLogin = false;
  bool showPassword = true;

  Future<void> loginUsingEmailAndPass(
      {required BuildContext context,
      required String email,
      required String password}) async {

        
    try {
      startLoginFunc();
      FirebaseAuth firebaseAuth = FirebaseAuth.instance;
      UserCredential? result = await firebaseAuth.signInWithEmailAndPassword(
          email: email, password: password);
      if (result.user != null) {
        //add value to the userInfoModel
        if (context.mounted) {
            InitData.init(context: context);
        }
      }
    } on FirebaseAuthException catch (e){
      Fluttertoast.showToast(msg: e.message.toString());
      startLoginFunc();
    } catch (error) {
      debugPrint("---------$error");
      startLoginFunc();
 
    }
  }



  void startLoginFunc() {
    startLogin = !startLogin;
    notifyListeners();
  }

  void setShowPassword({required bool visiblePassowrd}) {
    showPassword = visiblePassowrd;
    notifyListeners();
  }

}

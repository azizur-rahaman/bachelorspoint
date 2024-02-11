import 'package:bachelorspoint/resources/init_data.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class LoginProvider with ChangeNotifier {
  bool startLogin = false;
  bool showPassword = true;

  loginUsingEmailAndPass(
      {required BuildContext context,
      required String email,
      required String password}) async {

        
    try {
      startLoginFunc();
      FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
      UserCredential? result = await _firebaseAuth.signInWithEmailAndPassword(
          email: email, password: password);
      if (result.user != null) {
        //add value to the userInfoModel
        if (context.mounted) {
            await InitData.init(context: context);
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



  startLoginFunc() {
    startLogin = !startLogin;
    notifyListeners();
  }

  setShowPassword({required bool visiblePassowrd}) {
    showPassword = visiblePassowrd;
    notifyListeners();
  }

}

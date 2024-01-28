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
          await getDataFromDocAndInitHive(context: context, email: email);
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

  getDataFromDocAndInitHive(
      {required BuildContext context, required email}) async {
    DocumentSnapshot<Map<String, dynamic>> result =
        await FirebaseFirestore.instance.collection('users').doc(email).get();

    //initializing to hive...


    //initialize data to the global veriable

    debugPrint("Data Initialization success..");

    if (context.mounted) {
      startLoginFunc();

    }
  }
  // it's not working for firebase firestore [ permission/access ]
}

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class SignUpProvider with ChangeNotifier {
  bool dontPassword = true;
  bool startLogin = false;

  //
  final _firebaseAuth = FirebaseAuth.instance;

  void setDontPassword({required bool visiblePassowrd}) {
    dontPassword = visiblePassowrd;
    notifyListeners();
  }

  Future<void> registerUserWithEmailAndPass(
      {required String email,
      required password,
      required BuildContext context}) async {
    startLoginFunc();

    try {
      UserCredential? user = await _firebaseAuth.createUserWithEmailAndPassword(
          email: email, password: password);

      if (user.user != null) {
        startLoginFunc();
        if (context.mounted) {
          debugPrint(
              "Success -------------- ${_firebaseAuth.currentUser!.email}");

          Fluttertoast.showToast(

              msg: "Successfully logged in",
              backgroundColor: Colors.green,
              textColor: Colors.white);
          // goTo(context: context, route: "/complete_profile");
  
        }
      } else {
        if (context.mounted) {
          Fluttertoast.showToast(
           
              msg: "Something is wrong!",
              textColor: Colors.red);
        }
      }
    } catch (onError) {
      debugPrint("onError---->: $onError");
      startLoginFunc();
    }
  }

  void startLoginFunc() {
    startLogin = !startLogin;
    notifyListeners();
  }
  
}

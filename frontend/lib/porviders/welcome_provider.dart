import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class WelcomeProvider with ChangeNotifier {
  bool showFeaturesPage = false;
  String imagePath = "assets/images/meditationing_girl.svg";
  String taskTitle = "Easy task & work management with pomo";

  PageController controller = PageController();

  //
  void splashScreen({required BuildContext context}) async {
    await Future.delayed(const Duration(seconds: 3));

    User? user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      debugPrint("User: $user ----------->");
      debugPrint("user is signed in => From Welcome provider");
    }

    if (context.mounted) notifyListeners();
  }
}
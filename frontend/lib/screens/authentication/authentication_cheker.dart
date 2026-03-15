import 'package:bachelorspoint/config/color_manager.dart';
import 'package:bachelorspoint/screens/home_view.dart';
import 'package:bachelorspoint/screens/welcome_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthenticationChecker extends StatefulWidget {
  const AuthenticationChecker({super.key});

  @override
  State<AuthenticationChecker> createState() => _AuthenticationCheckerState();
}

class _AuthenticationCheckerState extends State<AuthenticationChecker> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder(
        stream: FirebaseAuth.instance.authStateChanges(), builder: (_, snapshot){
          // FirebaseAuth.instance.signOut();
          if(snapshot.connectionState == ConnectionState.active){
            if(snapshot.hasData){
              return const HomeView();
            }else if(snapshot.hasError){
              return Center(child: Text(snapshot.error.toString()));
            }
          }

          if(snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: ColorManager.primary));
          }

          return const WelcomePage();
        }),
    );
  }
}
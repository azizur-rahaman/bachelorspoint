import 'package:bachelorspoint/screens/authentication/login_options/login_options_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Column(
      children: [

        InkWell(
          onTap: () async{
            await FirebaseAuth.instance.signOut();
            if(context.mounted){
            Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => LoginOptionsPage()), (route) => false);
            }
          },
          child: const Icon(Icons.logout)),
      ],
      )),
    );
  }
}
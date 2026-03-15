import 'package:bachelorspoint/config/app_theme.dart';
import 'package:bachelorspoint/firebase_options.dart';
import 'package:bachelorspoint/porviders/login_options_provider.dart';
import 'package:bachelorspoint/porviders/login_provider.dart';
import 'package:bachelorspoint/porviders/mess_provider.dart';
import 'package:bachelorspoint/porviders/personal_info_provider.dart';
import 'package:bachelorspoint/porviders/sign_up_provider.dart';
import 'package:bachelorspoint/porviders/user_provider.dart';
import 'package:bachelorspoint/porviders/welcome_provider.dart';
import 'package:bachelorspoint/screens/splash_screen.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:bachelorspoint/utils/constants.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

void main() async{

  WidgetsFlutterBinding.ensureInitialized();
  // MobileAds.instance.initialize();
  
  try {
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    // On web, initialization might hang without a Client ID.
    await GoogleSignIn.instance.initialize();
  } catch (e) {
    debugPrint("Initialization error: $e");
  }

  runApp(MultiProvider(
    key: multiProviderKey,
    providers: [
      ChangeNotifierProvider(create: (_) => LoginProvider()),
      ChangeNotifierProvider(create: (_) => LoginOptionsProvider()),
      ChangeNotifierProvider(create: (_) => SignUpProvider()),
      ChangeNotifierProvider(create: (_) => WelcomeProvider()),
      ChangeNotifierProvider(create: (_) => UserProvider()),
      ChangeNotifierProvider(create: (_) => MessProvider()),
      ChangeNotifierProvider(create: (_) => PersonalInfoProvider()),
    ],
    builder: (context, child) => const BachelorsPoint(),
   
    ));
}

class BachelorsPoint extends StatelessWidget {
  const BachelorsPoint({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      // Use builder only if you need to use library outside ScreenUtilInit context
      builder: (_ , child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'First Method',
          // You can use the library anywhere in the app even in theme
          theme: themeData,
          
          home: const SplashView(),
        );
      },

    );
    
  }
}
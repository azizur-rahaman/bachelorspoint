import 'package:bachelorspoint/config/app_theme.dart';
import 'package:bachelorspoint/config/dependency_injection.dart';
import 'package:bachelorspoint/features/auth/presentation/providers/auth_provider.dart';
import 'package:bachelorspoint/features/mess/presentation/providers/mess_provider.dart';
import 'package:bachelorspoint/features/social/presentation/providers/social_provider.dart';
import 'package:bachelorspoint/features/home/presentation/pages/splash_page.dart';
import 'package:bachelorspoint/core/constants/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDI();

  runApp(MultiProvider(
    key: multiProviderKey,
    providers: [
      ChangeNotifierProvider(create: (_) => sl<AuthProvider>()),
      ChangeNotifierProvider(create: (_) => sl<MessProvider>()),
      ChangeNotifierProvider(create: (_) => sl<SocialProvider>()),
    ],
    builder: (context, child) => const BachelorsPoint(),
  ));
}

class BachelorsPoint extends StatelessWidget {
  const BachelorsPoint({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 852),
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
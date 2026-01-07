import 'package:flutter/material.dart';
import 'package:task_manager/ui/screens/forget_password_email_verify.dart';
import 'package:task_manager/ui/screens/forget_password_otp_verify.dart';
import 'package:task_manager/ui/screens/login_page.dart';
import 'package:task_manager/ui/screens/main_navbar_holder_screen.dart';
import 'package:task_manager/ui/screens/register_page.dart';
import 'package:task_manager/ui/screens/reset_password.dart';
import 'package:task_manager/ui/screens/splash_screen.dart';
import 'package:task_manager/ui/screens/update_profile_screen.dart';
import 'package:task_manager/ui/themes/app_theme.dart';

class TaskManagerApp extends StatefulWidget {
  const TaskManagerApp({super.key});
  static GlobalKey<NavigatorState> navigator = GlobalKey<NavigatorState>();


  @override
  State<TaskManagerApp> createState() => _TaskManagerAppState();
}

class _TaskManagerAppState extends State<TaskManagerApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      initialRoute: '/SplashScreen',
      routes: {
        '/SplashScreen': (_) => SplashScreen(),
        '/Login': (_) => LoginPage(),
        '/Register': (_) => RegisterPage(),
        '/NavBar': (_) => MainNavbarHolderScreen(),
        '/UpdateProfile': (_) => UpdateProfileScreen(),
        'forgetPasswordEmailVerify': (context) => ForgetPasswordEmailVerify(),
        'forgetPasswordOtpVerify': (context) => ForgetPasswordOtpVerify(),
        'resetPassword': (context) => ResetPassword(),

      },
    );
  }
}

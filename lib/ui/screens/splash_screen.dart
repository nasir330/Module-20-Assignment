import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:task_manager/providers/auth_provider.dart';
import 'package:task_manager/ui/controller/auth_controller.dart';
import 'package:task_manager/ui/utils/assets_path.dart';
import 'package:task_manager/ui/widgets/screens_background.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _nextScreen();
  }

  Future<void> _nextScreen() async {
    await Future.delayed(Duration(seconds: 3));
   final authProvider= Provider.of<AuthProvider>(context, listen: false);
  await authProvider.loadUserData();
    Navigator.pushReplacementNamed(context, authProvider.isLoggedIn ? '/NavBar' : '/Login');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreensBackground(
        child: Center(child: SvgPicture.asset(AssetsPath.logoSVG, height: 100)),
      ),
    );
  }
}

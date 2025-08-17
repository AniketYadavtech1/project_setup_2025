import 'package:flutter/material.dart';

import '../../utils/app_images.dart';
import '../../utils/local_storage.dart';
import 'login_screen.dart';
import 'new_bottom_bar.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () async {
      if (await LocalStorage.getUserId() != "") {
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (con) => NewBottomBar()), (route) => false);
      } else {
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (con) => LoginScreen()), (route) => false);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff1ffe4),
      body: Center(
        child: Image.asset(height: 125, width: 125, AppImages.banner),
      ),
    );
  }
}

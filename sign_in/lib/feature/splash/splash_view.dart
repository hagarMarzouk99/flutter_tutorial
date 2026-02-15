import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sign_in/feature/auth/Sign_in_view.dart';
class SplashView extends StatefulWidget {
  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {

  @override
  void initState() {
    super.initState();



     Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginView() ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
           Image.asset(
            'assets/images/splash-screen-bg 1.png',
            fit: BoxFit.cover,
          ),
           Image.asset('assets/images/logo.png'),
      ]
            ),

    );
  }
}

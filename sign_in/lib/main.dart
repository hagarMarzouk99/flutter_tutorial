import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sign_in/core/widgets/widgets_of_sign_in_screen/text_button.dart';
import 'package:sign_in/feature/main_page/main_page.dart';
import 'package:sign_in/feature/splash/splash_view.dart';

import 'core/widgets/widgets_of_sign_in_screen/CustomTextFormField.dart';
import 'feature/auth/Sign_in_view.dart';

void main() {
  runApp(MyApp(),);
}

class MyApp extends StatelessWidget {
  MyApp({
    super.key,

  });

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360,800),
      builder: (context , child){
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          home:SplashView()
        );
      },

    );




  }
}



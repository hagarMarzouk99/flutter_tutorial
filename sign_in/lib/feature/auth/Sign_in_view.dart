import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/widgets/widgets_of_sign_in_screen/CustomTextFormField.dart';
import '../../core/widgets/widgets_of_sign_in_screen/text_button.dart';
import '../main_page/main_page.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.white,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 50.h),

                      Center(
                        child: Image.asset('assets/images/logo.png'),
                      ),

                      SizedBox(height: 32.h),

                      Center(
                        child: Text(
                          'Sign in to your account',
                          style: TextStyle(
                            color: const Color(0xFF004643),
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),

                      SizedBox(height: 24.h),

                      Text(
                        'Email Address',
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      SizedBox(height: 8.h),

                      CustomTextFormField(
                        controller: emailController,
                        hinttext: 'Enter your email address',
                      ),

                      SizedBox(height: 16.h),

                      Text(
                        'Password',
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      SizedBox(height: 8.h),

                      CustomTextFormField(
                        controller: passwordController,
                        hinttext: 'Enter your password',
                        suffixIcon: const Icon(Icons.visibility),
                      ),

                      SizedBox(height: 8.h),

                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {},
                          child: const Text('Forget Password ?'),
                        ),
                      ),

                      SizedBox(height: 24.h),

                      AppButton(title: 'Sign in' ,

                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => MainPage(),
                            ),
                          );
                        }),

                      SizedBox(height: 16.h),

                      Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/images/google.png',
                              height: 48.r,
                              width: 48.r,
                            ),
                            SizedBox(width: 8.w),
                            SvgPicture.asset(
                              'assets/icons/facebook.svg',
                              height: 48.r,
                              width: 48.r,
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 40.h),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text("Don’t have an account?"),
                          TextButton(
                            onPressed: () {},
                            child: const Text('Create Account'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
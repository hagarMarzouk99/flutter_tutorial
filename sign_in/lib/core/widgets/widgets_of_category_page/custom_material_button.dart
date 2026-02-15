import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomMaterialButton extends StatelessWidget {
  final String text;
  final ImageIcon icon;
  const CustomMaterialButton({super.key, required this.text, required this.icon});

  @override
  Widget build(BuildContext context) {
    return  Container(
      height: 36.h,
      color: Color(0xFFF5F5F5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            text,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500
            ),
          ),

          IconButton(onPressed: (){}, icon: icon)


        ],
      ),
    );
  }
}

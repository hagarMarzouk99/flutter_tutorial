import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomSearchField extends StatelessWidget{
  final String  hintText ;
  final Widget prefixIcon;

  const CustomSearchField({super.key, required this.hintText, required this.prefixIcon});
  @override
  Widget build(BuildContext context,) {
    return Padding(
      padding: EdgeInsets.all(16.r),
      child: TextField(
        decoration: InputDecoration(
          hintText: hintText,
          prefixIcon: prefixIcon,
          fillColor: Color(0xFFF5F5F5),
          filled: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide.none
          )


        ),

      ),
    );


  }

}
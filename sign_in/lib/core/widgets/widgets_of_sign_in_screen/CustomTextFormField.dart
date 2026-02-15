import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomTextFormField extends StatelessWidget{


  final TextEditingController controller ;
  final String hinttext;
  final Widget? suffixIcon;
  final Widget? prefixIcon;


  const CustomTextFormField({super.key, required this.controller, required this.hinttext, this.suffixIcon, this.prefixIcon});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height : 48.h,
      width : double.infinity,
      child : TextFormField(
        // text from user
        controller: controller,

        decoration: InputDecoration(

          // hint text
          hintText: hinttext,
          hintStyle: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
            color: Color(0xFFC4C4C4)
          ),
        contentPadding: EdgeInsets.symmetric(horizontal: 16.r, vertical: 14.r),
        
        // suffix icon
        suffixIcon : suffixIcon ,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
        ) ,

        // prefix icon
        prefixIcon: prefixIcon,



          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide(
              color: Color(0xFFC4C4C4),
            ),
          ),

            focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    borderSide: BorderSide(
                      color: Color(0xFF004643),
                      width: 1.5.r,


                    )
          )




        )

      )
    );

  }
  
}
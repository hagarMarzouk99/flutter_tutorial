import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sign_in/feature/category/product_item_details.dart';

import '../../../feature/category/category_item_details.dart';

class CustomCategoryItem extends StatelessWidget {
  const CustomCategoryItem({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Navigator.push(context,
          MaterialPageRoute(builder: (_) => ProductItemDetails(),),);
      },
      child: GestureDetector(

        child: SizedBox(
          height: 64.h,
          width: double.infinity,
          child: Padding(
            padding:  EdgeInsets.all(16.r),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 18.r,
                  backgroundImage: AssetImage('assets/images/avatar.png'),

                ),
                SizedBox(width: 16.w),
                Text(
                  'Furniture',
                  style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF212121)
                  ),
                )


              ],

            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../feature/category/category_item_details.dart';

class VerticalCategoryItem extends StatelessWidget {
  final String title;
  final String image;


  const VerticalCategoryItem({
    super.key,
    required this.title,
    required this.image ,

  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Navigator.push(context,
            MaterialPageRoute(builder: (_) => const CategoryItemDetails(),),);
      },
      child: Container(
        height: 120.h,
        decoration: BoxDecoration(
          color: const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          children: [
            // Text
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(left: 30.w , bottom: 40.h),
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
              ),
            ),

            // Image
            ClipRRect(
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(8.r),
                bottomRight: Radius.circular(8.r),
              ),
              child: Image.asset(
                image,
                height: 120.h,
                width: 82.w,
                fit: BoxFit.cover,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sign_in/core/widgets/widgets_of_category_page/custom_category_item.dart';

class CustomListView extends StatelessWidget {



  const CustomListView({
    super.key,


  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
          padding: EdgeInsets.only(left: 8),
          scrollDirection: Axis.vertical,
          itemBuilder: (context, index) => CustomCategoryItem(),
          separatorBuilder: (context, index) => SizedBox(height: 5.h,),
          itemCount: 15
      ),
    );
  }
}
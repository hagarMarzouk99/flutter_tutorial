import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sign_in/core/widgets/widgets_of_main_page/horizontal_category_item.dart';
 

class ListViewHorzontal extends StatelessWidget {

  

  const ListViewHorzontal({
    super.key,

   
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 104.h,
      child: ListView.separated(
        padding: EdgeInsets.only(left: 8),
        scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) => HorizontalCategoryItem(image: 'assets/images/pic.png', text: 'best of 2020'),
          separatorBuilder: (context, index) => SizedBox(width: 10.w,),
          itemCount: 8
      ),


    );
  }
}
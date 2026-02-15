import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sign_in/core/widgets/widgets_of_main_page/vertical_category_item.dart';

class ListViewVertical extends StatelessWidget {



  const ListViewVertical({
    super.key,


  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
          padding: EdgeInsets.only(left:8.w),
          scrollDirection: Axis.vertical,
          itemBuilder: (context, index) => VerticalCategoryItem(image: 'assets/images/pic2.png',title :'Kitchen' ),
          separatorBuilder: (context, index) => SizedBox(height:10.w,),
          itemCount: 15
      ),
    );
  }
}
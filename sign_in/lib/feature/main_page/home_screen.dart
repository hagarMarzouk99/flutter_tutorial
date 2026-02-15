import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/widgets/widgets_of_main_page/category_list_view.dart';
import '../../core/widgets/widgets_of_main_page/custom_search_field.dart';
import '../../core/widgets/widgets_of_main_page/vertical_list_view.dart';

class HomeScreen extends StatelessWidget {
  final TextEditingController searchController;

  const HomeScreen({super.key, required this.searchController});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        children: [
          SizedBox(height: 58.h),

          Text(
            'ulmo',
            style: TextStyle(fontSize: 32.sp, fontWeight: FontWeight.w600),
          ),

          CustomSearchField(
            hintText: 'Search',
            prefixIcon: Icon(
              Icons.search,
              size: 24.h,
              color: Color(0xFF9E9E9E),
            ),
          ),

          ListViewHorzontal(),
          SizedBox(height: 16.h,),
          ListViewVertical(),
        ],
      ),
    );
  }
}
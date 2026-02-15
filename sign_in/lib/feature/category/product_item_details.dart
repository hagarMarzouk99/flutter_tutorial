import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sign_in/core/widgets/widgets_of_category_page/custom_grid_view.dart';
import 'package:sign_in/core/widgets/widgets_of_category_page/custom_material_button.dart';
import 'package:sign_in/feature/category/category_item_details.dart';
import '../../core/widgets/widgets_of_main_page/custom_search_field.dart';

class ProductItemDetails extends StatefulWidget {

  const ProductItemDetails({super.key});

  @override
  State<StatefulWidget> createState() => _ProductItemDetails();
}

class _ProductItemDetails extends State<ProductItemDetails> {

  @override
  Widget build(BuildContext context) {

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          leading: IconButton(
            onPressed: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => CategoryItemDetails()));
            },
            icon: Icon(Icons.arrow_back, color: Colors.black),
          ),
          title: Text(
            'Furniture',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16.sp,
              color: Color(0xFF212121),
            ),
          ),
        ),
       body: Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomSearchField(
            hintText: 'Search',
            prefixIcon: Icon(
              Icons.search,
              size: 24.h,
              color: Color(0xFF9E9E9E),
            ),
          ),

          SizedBox(height: 12.h),

          // buttons
          Row(
            children: [
              Expanded(
                child: CustomMaterialButton(
                  text: 'Sort',
                  icon: ImageIcon(
                    AssetImage('assets/images/sort.png'),
                  ),
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: CustomMaterialButton(
                  text: 'Filter',
                  icon: ImageIcon(
                    AssetImage('assets/images/filter.png'),
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 10.h),

          // grid view
          Expanded(
            child: CustomGridView(),
          ),
        ],
      ),
    ),
      ),
    );
  }
}
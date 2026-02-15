import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sign_in/core/widgets/widgets_of_category_page/custom_list_view.dart';
import 'package:sign_in/feature/main_page/main_page.dart';

import '../../core/widgets/widgets_of_main_page/custom_search_field.dart';

class CategoryItemDetails extends StatefulWidget{
  const CategoryItemDetails({super.key});

  @override
  State<StatefulWidget> createState() => _CategoryItemDetails();

}


class _CategoryItemDetails extends State<CategoryItemDetails> {
  @override
  Widget build(BuildContext context,) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          leading: IconButton(
              onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) => MainPage()));
                },
              icon: Icon(Icons.arrow_back)),

          title: Title(color: Color(0xFF212121),
              child: Center(
                child: Text(
                  'Kitchen' ,
                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16.sp),),
              )),
        ),

        body: Column(
          children: [
            CustomSearchField(
              hintText: 'Search',
              prefixIcon: Icon(
            Icons.search,
          size: 24.h,
          color: Color(0xFF9E9E9E),
        )),
            Text('categories', style: TextStyle(fontWeight: FontWeight.bold , fontSize: 24.sp ),),

            SizedBox(height: 16.h,),

            CustomListView(),




          ],
        )
      )
    );
  }
}
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sign_in/core/widgets/widgets_of_sign_in_screen/CustomTextFormField.dart';
import 'package:sign_in/core/widgets/widgets_of_main_page/custom_search_field.dart';
import 'package:sign_in/core/widgets/widgets_of_main_page/horizontal_category_item.dart';
import 'package:sign_in/core/widgets/widgets_of_main_page/vertical_category_item.dart';

import '../../core/widgets/app_navigator_bar.dart';
import '../../core/widgets/widgets_of_main_page/category_list_view.dart';
import '../../core/widgets/widgets_of_main_page/vertical_list_view.dart';
import 'home_screen.dart';

class MainPage extends StatefulWidget{
  const MainPage({super.key});

  @override
  State<StatefulWidget> createState() => _MainPageView();


}

class _MainPageView extends State<MainPage>{
  final searchController = TextEditingController();
  int currentIndex= 0;

  late final List<Widget> screens;

  @override
  void initState() {
    super.initState();
    screens = [
      HomeScreen(searchController: searchController),
      Center(child: Text('Bag Screen')),
      Center(child: Text('Favorite Screen')),
      Center(child: Text('Profile Screen')),
    ];
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context, ) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:SafeArea(

        child: Scaffold(

              backgroundColor: Colors.white,

              body: SafeArea(
                child: screens[currentIndex],
              ),

              bottomNavigationBar: BottomNavigationBar(
                currentIndex: currentIndex,
                selectedItemColor: Color(0xFF212121),
                unselectedItemColor: Color(0xFFBDBDBD),
                type: BottomNavigationBarType.fixed,

                onTap: (index) {
                  setState(() {
                    currentIndex = index;
                  });
                },

                items: const [
                  BottomNavigationBarItem(
                    icon: ImageIcon(AssetImage('assets/images/logotype.png')),
                    label: 'logo',
                  ),
                  BottomNavigationBarItem(
                    icon: ImageIcon(AssetImage('assets/images/bag.png')),
                    label: 'bag',
                  ),
                  BottomNavigationBarItem(
                    icon: ImageIcon(AssetImage('assets/images/heart.png')),
                    label: 'favorite',
                  ),
                  BottomNavigationBarItem(
                    icon: ImageIcon(AssetImage('assets/images/user.png')),
                    label: 'profile',
                  ),
                ],
              ),
            )
                ),


    );

  }

}
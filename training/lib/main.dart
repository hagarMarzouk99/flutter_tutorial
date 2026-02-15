import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  List empolyee =['hagar','waleed','hamdi'];

    MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Title(color: Colors.teal, child: Text('List View')),
        ),
        body : SizedBox(
          height: 400,

          child:  ListView.builder(
             itemCount: 3,
            itemBuilder:(context , i){
               return Text(empolyee[i]);
               },


          ),
        )
      ),
    );
  }
}

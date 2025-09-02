import 'package:flutter/material.dart';
//import 'package:hive_flutter/adapters.dart';
import 'package:todo_application/Pages/home_pages.dart';
//import 'package:hive/hive.dart';

void main() //async
{
  // await Hive.initFlutter();
  // var box=Hive.openBox('mybox');
  
  runApp(app());
}
class app extends StatelessWidget{

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "To_Do Application",
      theme: ThemeData(
        primarySwatch: Colors.yellow,
        useMaterial3: false,
      ),
      debugShowCheckedModeBanner: false,
       home: HomePage(),
    );
  } 
}
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:takyon_task/controller/user_controller.dart';
import 'package:takyon_task/view/user_page.dart';

void main(){
  runApp(
    ChangeNotifierProvider(create: (context)=>UserController(),
    child: const MyApp(),)
  );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: UserData(),
    );
  }
}
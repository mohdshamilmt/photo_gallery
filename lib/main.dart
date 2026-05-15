import 'package:flutter/material.dart';
import 'package:photo_gallery_app/controller/home_screen_controller.dart';
import 'package:photo_gallery_app/view/home_screen/home_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => HomeScreenCtrlr()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: PhotoListPage(),
      ),
    );
  }
}

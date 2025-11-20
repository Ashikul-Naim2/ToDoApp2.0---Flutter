import 'package:flutter/material.dart';
import 'package:todo/page/home_page.dart';
import 'package:hive_flutter/hive_flutter.dart';

Future<void> main() async {
  //int it the hive
  await Hive.initFlutter();
  var box = await Hive.openBox("mybox");

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Windows Flutter App',
      theme: ThemeData(primarySwatch: Colors.yellow),
      home: const MyHomePage(),
    );
  }
}

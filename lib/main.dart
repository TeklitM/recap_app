import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recap_app/views/home_page.dart';

import 'controllers/counter_controller.dart';
import 'controllers/form_controller.dart';
import 'controllers/post_controller.dart';

void main() {
  runApp(const MyApp());
  Get.put(CounterController());
  Get.put(PostController());
  Get.put(FormController());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const HomePage(),
    );
  }
}

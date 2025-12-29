import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recap_app/views/counter_page.dart';
import 'package:recap_app/views/form_page.dart';
import 'package:recap_app/views/posts_page.dart';

import '../widgets/primary_button.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recap Home')),
      body: Column(
        children: [
          PrimaryButton(text: 'Counter', onTap: () => Get.to(CounterPage())),
          PrimaryButton(text: 'Posts', onTap: () => Get.to(PostsPage())),
          PrimaryButton(text: 'Form', onTap: () => Get.to(FormPage())),
        ],
      ),
    );
  }
}

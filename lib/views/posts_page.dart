import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/post_controller.dart';

class PostsPage extends StatelessWidget {
  final controller = Get.find<PostController>();

  @override
  Widget build(BuildContext context) {
    controller.fetchPosts();

    return Scaffold(
      appBar: AppBar(title: const Text('Posts')),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        return ListView.builder(
          itemCount: controller.posts.length,
          itemBuilder: (_, i) =>
              ListTile(title: Text(controller.posts[i].title)),
        );
      }),
    );
  }
}

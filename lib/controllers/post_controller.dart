import 'package:get/get.dart';

import '../models/post_model.dart';
import '../services/api_service.dart';

class PostController extends GetxController {
  var posts = <Post>[].obs;
  var isLoading = false.obs;

  Future<void> fetchPosts() async {
    isLoading.value = true;
    posts.value = await ApiService.getPosts();
    isLoading.value = false;
  }
}

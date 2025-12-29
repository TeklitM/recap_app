import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../services/storage_service.dart';

class FormController extends GetxController {
  final nameController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  void submit() {
    if (formKey.currentState!.validate()) {
      StorageService.saveName(nameController.text);
      Get.snackbar('Success', 'Data saved locally');
    }
  }
}

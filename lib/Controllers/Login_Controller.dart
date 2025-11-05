import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import 'package:http/http.dart' as http;

class LogingController extends GetxController {
  final emailController = TextEditingController().obs;
  final passwordController = TextEditingController().obs;

  RxBool loading = false.obs;

  void calloginApi() async {
    try {
      loading.value = true;

      final respons = await http.post(

        Uri.parse("https://reqres.in/api/login"),

        body: {
          "email": emailController.value.text,
          "password": passwordController.value.text,
        },

        headers: {"Authorization": "Token"},
      );

      var data = jsonDecode(respons.body);

      print(respons.statusCode);

      print(data);

      if (respons.statusCode == 200) {
        loading.value = false;

        Get.snackbar("Longin Successful", "User Longin Successfully");
      } else {
        loading.value = false;
        Get.snackbar("Longin Failed", "Longin not Successful");
      }
    } catch (e) {
      print(e);
    }
  }
}

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:local_market/screens/thired_page.dart';

class ControllerGetx extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isLogin = false.obs;
  RxBool isEmailVerified = false.obs;
  RxBool isChecking = true.obs;
  @override

  Future<void> login(String email, String password) async {
    try {
      isLoading.value = true;
      

      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        Get.snackbar(
          'Error',
          'هذا الإيميل غير مسجل',
          duration: Duration(seconds: 3),
          colorText: Colors.black,
        );
      } else if (e.code == 'wrong-password') {
        Get.snackbar(
          'Error',
          'كلمة المرور خاطئة',
          duration: Duration(seconds: 3),
          colorText: Colors.black,
        );
      } else {
        Get.snackbar(
          'Error',
          e.message ?? 'حدث خطأ',
          duration: Duration(seconds: 3),
          colorText: Colors.black,
        );
        print('=========== ${e.message}');
      }
    } finally {
      isLoading.value = false;
    }
  }
 
}
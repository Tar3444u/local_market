import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
class TestControllergetx extends GetxController {
 RxBool isLoading = false.obs;

  Future<void> login(String email, String password) async {
    try {
      isLoading.value = true;

      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        Get.snackbar('Error', 'هذا الإيميل غير مسجل');
      } else if (e.code == 'wrong-password') {
        Get.snackbar('Error', 'كلمة المرور خاطئة');
      } else {
        Get.snackbar('Error', e.message ?? 'حدث خطأ');
      }
    } finally {
      isLoading.value = false;
    }
  }}
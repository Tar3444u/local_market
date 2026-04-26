import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';

class Googleservice {
  // 1. عرف الكائن خارج الدالة مع إضافة الـ Client ID الذي نسخته
static final GoogleSignIn _googleSignIn = GoogleSignIn(
  serverClientId: '1070949420098-2hksvj80idhl17rjrubbc3ge3qmm3uha.apps.googleusercontent.com',
);

static Future<User?> signInWithGoogle() async {
  try {
    // 2. استخدم الكائن الذي عرفناه بالأعلى
    final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

    if (googleUser == null) {
      throw Exception('Google Sign In Cancelled');
    }

    final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

    // التأكد من الحصول على الـ idToken
    if (googleAuth.idToken == null) {
      throw Exception('idToken is null → OAuth not configured');
    }

    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    final userCredential = await FirebaseAuth.instance.signInWithCredential(credential);

    return userCredential.user;
  } catch (error) {
    Get.snackbar('Error', error.toString());
    print('ERROR: $error');
    return null;
  }
}
}
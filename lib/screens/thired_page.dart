import 'dart:math';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:local_market/controller/controller_getx.dart';
import 'package:local_market/screens/main_page.dart';
import 'package:local_market/widgets/item_menuAnchor.dart';

class ThiredPage extends StatefulWidget {
  ThiredPage({super.key});
  static final String keythiredpage = '/thired_page';

  @override
  State<ThiredPage> createState() => _ThiredPageState();
}

class _ThiredPageState extends State<ThiredPage> {
  final user = Get.find<ControllerGetx>();
  @override
  @override
  void initState() {
    super.initState();

    // ever(user.isEmailVerified, (verified) {
    //   if (verified == true) {
    //     Get.offAllNamed(ThiredPage.keythiredpage);
    //   }
    // });

    startChecking();
  }

  void startChecking() async {
    user.isChecking.value = true;
    await FirebaseAuth.instance.currentUser?.reload();
    final updatedUser = FirebaseAuth.instance.currentUser;

    user.isEmailVerified.value = updatedUser?.emailVerified ?? false;

    user.isChecking.value = false;
  }

  //  void checkemailverification() async{
  //    FirebaseAuth.instance.currentUser?.reload();
  //    final theupdateuser=FirebaseAuth.instance.currentUser!;
  //    user.isEmailVerified.value=theupdateuser.emailVerified;
  //  }
  @override
  Widget build(BuildContext context) {
      final currentUser = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          SizedBox(width: 10),
          itemMenuAnchor(),
          Spacer(),
          Text('Online Market'),
          SizedBox(width: 20),
        ],
      ),
      body: Obx(
        () => Center(
          child: Stack(
            children: [
              SingleChildScrollView(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: 300,
                        child: ElevatedButton(
                          onPressed: () {},
                          child: Text(
                            'Seller Page',
                            style: TextStyle(fontSize: 30),
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      SizedBox(
                        width: 300,
                        child: ElevatedButton(
                          onPressed: () {},
                          child: Text(
                            'Buyer Page',
                            style: TextStyle(fontSize: 30),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (user.isChecking.value)
                Container(
                  color: Colors.black.withOpacity(0.5),
                  child: Center(child: CircularProgressIndicator()),
                ),
if (!(FirebaseAuth.instance.currentUser?.emailVerified ?? false))                ElevatedButton(
                  onPressed: () async {
                    if (FirebaseAuth.instance.currentUser == null) return;

                    await FirebaseAuth.instance.currentUser!
                        .sendEmailVerification();

                    Get.snackbar(
                      'تنبيه',
                      'يرجى التحقق من بريدك الإلكتروني لإكمال عملية تسجيل الدخول',
                    );
                  },
                  child: Text('Verify email'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

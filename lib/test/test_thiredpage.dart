import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:local_market/test/test_controllergetx.dart';
import 'package:local_market/test/test_mainpage.dart';
class TestThiredpage extends StatefulWidget {
  const TestThiredpage({super.key});
  static final String keythiredpage = '/testthiredpage';
  @override
  State<TestThiredpage> createState() => _TestThiredpageState();
}

class _TestThiredpageState extends State<TestThiredpage> {
  final user=FirebaseAuth.instance.currentUser;
   @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Thired Page'), centerTitle: true),
      body: Center(child:
      user !=null && user!.emailVerified ?
      Column(children:[
          ElevatedButton(
                    onPressed: () {},
                    child: Text('Seller Page'),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {},
                    child: Text('Buyer Page'),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: ()async {
                     FirebaseAuth.instance.signOut();
                    Get.offAllNamed(TestMainpage.keymainpage);
                     
                    },
                    child: Text('Sing out'),
                  ),
      ]): ElevatedButton(
                onPressed: () async {
                  if (user != null) {
                    await user!.sendEmailVerification();

                    Get.snackbar(
                      'Verification',
                      'Check your email',
                    );

                    Get.offAllNamed(TestMainpage.keymainpage);
                  }
                },
                child: Text('Verify Email'),
              ),
      ),
    );
  }
}
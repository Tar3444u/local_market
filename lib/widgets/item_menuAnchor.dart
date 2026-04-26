// ignore: file_names
import 'package:firebase_auth/firebase_auth.dart' show FirebaseAuth;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:local_market/screens/main_page.dart';

Widget itemMenuAnchor() {
  if(FirebaseAuth.instance.currentUser!.emailVerified)
  {
  return MenuAnchor(
    builder: (context, controller, child) => ElevatedButton.icon(
       onPressed: () => controller.isOpen ? controller.close() : controller.open(),
      icon: Icon(Icons.menu),
      label: Text(FirebaseAuth.instance.currentUser!.email ?? "مستخدم غير مسجل"),
    ),
    menuChildren: [
      MenuItemButton(
        leadingIcon: Icon(Icons.person),
        onPressed:() {

        },
        child: Text('الملف الشخصي'),
      ),
      MenuItemButton(
        leadingIcon: Icon(Icons.logout),
        onPressed:() async {
         await   FirebaseAuth.instance.signOut();
          Get.snackbar("تسجيل الخروج", "تم تسجيل الخروج بنجاح",
          duration:Duration(seconds: 3),
          colorText: Colors.black
          
          );
          Get.offAllNamed(MainPage.keymainpage);
        },
        child: Text('تسجيل الخروج'),
      )
    ],
  );
  }
  return Container();
}

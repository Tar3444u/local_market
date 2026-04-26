import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:local_market/controller/controller_getx.dart';
import 'package:local_market/controller/getx_binding.dart';
import 'package:local_market/screens/thired_page.dart';
import 'package:local_market/test/test_bandinggetx.dart';
import 'package:local_market/test/test_disposed.dart';
import 'package:local_market/test/test_disposed1.dart';
import 'package:local_market/test/test_mainpage.dart';
import 'package:local_market/test/test_thiredpage.dart';
import '../screens/main_page.dart';
import 'package:get/get.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
       //GetxBinding(),
      debugShowCheckedModeBanner: false,
      initialRoute:MainPage.keymainpage,
      getPages: [
        GetPage(name:TestDisposed1.keytestdisposed1, page:()=> TestDisposed1()),
        GetPage(name:TestDisposed.keytestdisposed, page:()=>TestDisposed()),
        GetPage(name: MainPage.keymainpage, page: () => MainPage(),
        binding: GetxBinding(),
        ),
        GetPage(name: ThiredPage.keythiredpage, page: () => ThiredPage()
        , binding: GetxBinding(),
        ),
        GetPage(
          name: TestMainpage.keymainpage,
          page: () => TestMainpage(),
          binding: TestBandingGetX(),
        ),
        GetPage(
          name: TestThiredpage.keythiredpage,
          page: () => TestThiredpage(),
        
        ),
      ],
      theme: ThemeData(
        primarySwatch: Colors.blue,
        appBarTheme: AppBarTheme(
          backgroundColor: const Color.fromARGB(255, 28, 28, 29),
          foregroundColor: Colors.white,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            padding: EdgeInsets.symmetric(vertical: 15),
          ),
        ),
      ),
    );
  }
}

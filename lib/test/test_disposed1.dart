import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:local_market/test/test_disposed.dart';
class TestDisposed1 extends StatefulWidget {
  const TestDisposed1({super.key});
  static final String keytestdisposed1 = '/test_disposed1';

  @override
  State<TestDisposed1> createState() => _TestDisposed1State();
}

class _TestDisposed1State extends State<TestDisposed1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Test Disposed 1'), centerTitle: true),
      body: Center(
        child: ElevatedButton(onPressed:(){
          Get.toNamed(TestDisposed.keytestdisposed);
        }, child: Text('to conuter'))
      ),
      );
  }
}
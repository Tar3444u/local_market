import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:local_market/controller/controller_getx.dart';
import 'package:local_market/screens/second_page.dart';
import 'package:local_market/screens/thired_page.dart';
import 'package:local_market/test/test_controllergetx.dart';
import 'package:local_market/test/test_thiredpage.dart';

class TestMainpage extends StatefulWidget {
  const TestMainpage({super.key});
  static final String keymainpage = '/thrmainpage';

  @override
  State<TestMainpage> createState() => _TestMainpageState();
}

class _TestMainpageState extends State<TestMainpage> {
  @override
  void initState() {
    super.initState();

    FirebaseAuth.instance.authStateChanges().listen((User? user) {
      if (user != null) {
        Get.offAllNamed(TestThiredpage.keythiredpage);
      }
    });
  }

  final controllergetx = Get.find<TestControllergetx>();

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Welcome Page'), centerTitle: true),
      body: Obx(() {
        return Stack(
          children: [
            if (controllergetx.isLoading.value)
              Center(child: CircularProgressIndicator()),

            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: Form(
                  key: formKey,
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TextFormField(
                          controller: emailController,
                          validator: (value) =>
                              value!.isEmpty ? 'Enter email' : null,
                          decoration: InputDecoration(
                            labelText: 'Email',
                            border: OutlineInputBorder(),
                          ),
                        ),
                        SizedBox(height: 20),
                        TextFormField(
                          controller: passwordController,
                          validator: (value) =>
                              value!.isEmpty ? 'Enter password' : null,
                          decoration: InputDecoration(
                            labelText: 'Password',
                            border: OutlineInputBorder(),
                          ),
                        ),
                        SizedBox(height: 40),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () async {
                              if (formKey.currentState!.validate()) {
                                await controllergetx.login(
                                  emailController.text.trim(),
                                  passwordController.text.trim(),
                                );
                              }
                            },
                            child: Text('Login'),
                          ),
                        ),
                        SizedBox(height: 20),
                        TextButton(
                          onPressed: () {
                            Get.to(() => SecondPage());
                          },
                          child: Text('Sign Up'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}

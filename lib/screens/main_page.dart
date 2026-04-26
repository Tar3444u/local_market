import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:local_market/classes/googleservice.dart';
import 'package:local_market/controller/controller_getx.dart';
import 'package:local_market/screens/second_page.dart';
import 'package:local_market/screens/thired_page.dart';

class MainPage extends StatefulWidget {
  MainPage({super.key});
  static final String keymainpage = '/main_page';

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  TextEditingController emailController = TextEditingController();

  TextEditingController passwordController = TextEditingController();
  final controllergetx = Get.find<ControllerGetx>();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  void initState() {
    super.initState();
    FirebaseAuth.instance.authStateChanges().listen((User? user) {
      if (user == null) {
        print('=============User is currently signed out!===============');
      } else {
        print('-----------------User is signed in!------------------------');
        Get.offAllNamed(ThiredPage.keythiredpage);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('The Main Page'), centerTitle: true),
      body: Obx(() {
        return Stack(
          children: [
            
           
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
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Please enter your email';
                            }
                          },
                          controller: emailController,
                          decoration: InputDecoration(
                            labelText: 'Email',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                        ),
                        SizedBox(height: 20),
                        TextFormField(
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Please enter your password';
                            }
                          },
                          controller: passwordController,
                          decoration: InputDecoration(
                            labelText: 'Password',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                        ),
                        SizedBox(height: 40),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () async {
                              await controllergetx.login(
                                emailController.text.trim(),
                                passwordController.text.trim(),
                              );
                            },
                            child: Text('Log in', style: TextStyle(fontSize: 18)),
                          ),
                        ),
                        SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('Don\'t have an account?'),
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => SecondPage(),
                                  ),
                                );
                              },
                              child: Text('Sign Up'),
                            ),
                          ],
                        ),
                    
                        SizedBox(height: 10),
                        Text('Or'),
                        SizedBox(height: 10),
                        TextButton(
                          onPressed: () async {
                            Googleservice.signInWithGoogle();
                          },
                          child: Text('Sing up with Google'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            if (controllergetx.isLoading.value)
              Center(child: CircularProgressIndicator()),
          ],
        );
      }),
    );
  }
}

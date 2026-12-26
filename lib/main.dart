import 'package:flutter/material.dart';
import 'package:flutter_widgets_lab/shared/widgets/custom_dropdown.dart';
import 'package:flutter_widgets_lab/shared/widgets/primary_button.dart';

import 'shared/widgets/custom_text_field.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  String? selectedCourse;

  Future<void> login() async {
    setState(() {
      isLoading = true;
    });

    try {
      await Future.delayed(const Duration(seconds: 3));
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  void submitForm() {
    if (formKey.currentState!.validate()) {
      login();
    }
  }

  bool isLoading = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Form(
                  key: formKey,
                  child: Column(
                    children: [
                      CustomTextField(
                        hintText: 'Enter email',
                        labelText: 'Email Address',
                        controller: emailController,
                        keyboardType: TextInputType.emailAddress,
                        prefixIcon: Icons.email_outlined,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Email is required';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 20),

                      CustomTextField(
                        hintText: 'Enter password',
                        labelText: 'Password',
                        controller: passwordController,
                        prefixIcon: Icons.lock_outlined,
                        obscureText: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Password required';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 20),

                      CustomDropdown(
                        labelText: 'Select courses',
                        items: [
                          'software engineerin',
                          'computer science',
                          'Multmedia technology',
                          'Computer Networking and information system engineering',
                          'information system',
                          'Cyber security',
                        ],
                        initialValue: selectedCourse,
                        onChanged: (value) {
                          setState(() {
                            selectedCourse = value;
                          });
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please select a course';
                          }
                          return null;
                        },
                      ),

                      PrimaryButton(
                        text: 'Login',
                        loadingText: 'Signing in...',
                        onPressed: submitForm,
                        isLoading: isLoading,
                        backgroundColor: Colors.green,
                        width: double.infinity,
                        height: 55,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_widgets_lab/shared/widgets/primary_button.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Future<void> login() async {
    setState(() {
      isLoading = true;
    });

    try {
      await Future.delayed(const Duration(seconds: 3));
    } finally {
      if (!mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: PrimaryButton(
            text: 'Login',
            loadingText: 'Loging in...',
            onPressed: login,
            backgroundColor: Colors.green,
            width: 300,
            height: 55,
            isLoading: isLoading,
          ),
        ),
      ),
    );
  }
}

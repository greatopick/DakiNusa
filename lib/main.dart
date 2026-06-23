import 'package:flutter/material.dart';
import 'package:dakinusa/pages/login_page.dart';

void main() {
  runApp(const DakiNusaApp());
}

class DakiNusaApp extends StatelessWidget {
  const DakiNusaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DakiNusa',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: LoginPage(),
    );
  }
}
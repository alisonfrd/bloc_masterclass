import 'package:bloc_masterclass/app/di/di.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupDI();
  runApp(
    MaterialApp(
      theme: ThemeData.dark(),
      home: Scaffold(appBar: AppBar(title: Text('Hello'))),
    ),
  );
}

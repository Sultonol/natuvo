import 'package:flutter/material.dart';
import 'package:natuvo/widgets/product_section.dart';
import 'widgets/pet_section.dart';
import 'widgets/category_section.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Natuvo",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: "Roboto", // ✅ font elegan bawaan Flutter
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.black),
          titleTextStyle: TextStyle(
            fontFamily: "Roboto",
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const PetSection(),
              const SizedBox(height: 20),
              // hapus const disini
              CategorySection(),
              ProductSection(),
            ],
          ),
        ),
      ),
    );
  }
}

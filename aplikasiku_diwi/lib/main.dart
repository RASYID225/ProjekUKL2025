import 'package:aplikasiku_diwi/Views/Beranda.dart';
import 'package:aplikasiku_diwi/Views/Linimasa.dart';
import 'package:aplikasiku_diwi/Views/Login.dart';
import 'package:aplikasiku_diwi/Views/Profile.dart';
import 'package:aplikasiku_diwi/Widget/SplashScreen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/Login': (context) =>  Login(),
        '/Beranda': (context) => Beranda(),
        '/Linimasa': (context) => LinimasaView(),
        '/Profil': (context) => Profile(),
      }
    );
  }
}


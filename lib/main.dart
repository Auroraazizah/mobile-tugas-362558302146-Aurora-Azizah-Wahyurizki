// import 'package:flutter/material.dart';
// import 'modul02/academic_dashboard_screen.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: AcademicDashboardScreen(),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'modul02/academic_dashboard_screen.dart';
import 'modul_01/profile_screen.dart';
import 'modul_03/screens/krs_list_screen.dart';
import 'modul_04/modul_04_app.dart';
import 'model_05/modul_05_app.dart';
import 'model_06/modul_06_app.dart';

void main() {
  runApp(const MyApp());
  //runApp(const MyApp1());
  //runApp(const MyApp2());
  //runApp(const Modul04App());
  //runApp(const Modul05App());
  runApp(const Modul06App());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AcademicDashboardScreen(),
    );
  }
}

class MyApp1 extends StatelessWidget {
  const MyApp1({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profil Mahasiswa TRPL',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1E1E1E)),
        useMaterial3: true,
      ),
      home: const ProfileScreen(),
    );
  }
}

class MyApp2 extends StatelessWidget {
  const MyApp2({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aplikasi KRS TRPL - Modul 03',
      
      // Tema Terang (Light Mode) dengan Material Design 3
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0284C7),
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(
          centerTitle: false,
          elevation: 0,
        ),
      ),
      
      // Tema Gelap (Dark Mode)
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0284C7),
          brightness: Brightness.dark,
        ),
      ),
      
      // Mengikuti tema sistem perangkat (Light/Dark)
      themeMode: ThemeMode.system,

      // Menjadikan KrsListScreen sebagai layar utama
      home: const KrsListScreen(),
    );
  }
}
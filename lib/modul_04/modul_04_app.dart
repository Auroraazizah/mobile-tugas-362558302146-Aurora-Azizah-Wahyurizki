import 'package:flutter/material.dart';
import 'screens/announcement_list_screen.dart';
import 'services/announcement_api.dart';

const bool kModeSimulasi = bool.fromEnvironment('SIMULASI');

class Modul04App extends StatelessWidget{
  const Modul04App({super.key});

@override
Widget build(BuildContext context){
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Modul 04 - Future & REST API Dasar',
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0284C7)),
      useMaterial3: true,
    ),
    home: AnnouncementListScreen(
      api: AnnouncementApi(modeSimulasi: kModeSimulasi),
    ),
  );
}
}

// import 'package:flutter/material.dart';
// import 'repositories/announcement_repository_impl.dart';
// import 'repositories/sample_announcement_repository.dart';
// import 'screens/announcement_list_screen.dart';

// class Modul04App extends StatelessWidget {
//   // Ubah flag ini menjadi `true` untuk Mode Offline (Data Sampel),
//   // atau `false` untuk Mode Online (REST API)
//   final bool useSampleData;

//   const Modul04App({super.key, this.useSampleData = false});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Modul 04 — Future & REST API',
//       theme: ThemeData(
//         useMaterial3: true,
//         colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0284C7)),
//       ),
//       home: AnnouncementListScreen(
//         // Cukup ganti instance repository di sini tanpa menyentuh file UI
//         repository: useSampleData
//             ? SampleAnnouncementRepository()
//             : AnnouncementRepositoryImpl(),
//       ),
//     );
//   }
// }
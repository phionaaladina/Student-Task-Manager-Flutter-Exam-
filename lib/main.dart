import 'package:material_ui/material_ui.dart';

import 'pages/home_page.dart';

// ============================================================
//  STUDENT TASK MANAGER - STARTER CODE
// ============================================================
//  This is where the app starts. The rest of the code is
//  organised into folders:
//
//    lib/models/   -> data classes (what a Task is)
//    lib/pages/    -> the screens / tabs of the app
//    lib/widgets/  -> small reusable pieces of the interface
//
//  Look for the "TODO" comments in each file - they show where
//  you will add your new features.
// ============================================================

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Task Manager',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(0, 174, 187, 205)),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

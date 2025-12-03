import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
// import 'package:responsive_framework/responsive_framework.dart' as rf;
import 'router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Supabase
  await Supabase.initialize(
    url: 'https://hjennsscwfaccsjvqkre.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImhqZW5uc3Njd2ZhY2NzanZxa3JlIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjQ3NTU3ODUsImV4cCI6MjA4MDMzMTc4NX0.T63O4O_rz1Sj2rA4G_L2clc9-iCAzTNpRXftLcIsx-A',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Bravoo Test App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      routerConfig: router,
       //builder: (context, child) => rf.ResponsiveWrapper.builder(
       //  child!,
      //   maxWidth: 1200,
      //   minWidth: 480,
      //   defaultScale: true,
      //   breakpoints: [
      //     const rf.ResponsiveBreakpoint.resize(480, name: rf.MOBILE),
      //     const rf.ResponsiveBreakpoint.autoScale(800, name: rf.TABLET),
      //     const rf.ResponsiveBreakpoint.resize(1000, name: rf.DESKTOP),
      //   ],
      // ),
    );
  }
}

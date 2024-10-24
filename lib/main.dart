import 'package:flutter/material.dart';
import 'package:imccalc/resultados/splash.dart';

void main() {
  
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    
    return MaterialApp(
      
        theme: ThemeData(
            primaryColor: const Color.fromARGB(255, 123, 185, 185),
            appBarTheme:
                const AppBarTheme(color: Color.fromARGB(255, 123, 185, 185))),
        home: const Splash());
  }
}

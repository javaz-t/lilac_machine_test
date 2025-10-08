import 'package:flutter/material.dart';
import 'package:lilac_machine_test/provider/movie_provider.dart';
import 'package:lilac_machine_test/screens/splash_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => MovieProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home:SplashScreen(),debugShowCheckedModeBanner: false,);// SplashScreen());
  }
}

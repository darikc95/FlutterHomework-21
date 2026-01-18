import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/movie_provider.dart';
import 'screens/movie_list_screen.dart';
import 'providers/auth_provider.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => MoviesProvider()..loadMovies()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    final isAuth = context.watch<AuthProvider>().isAuthorized;
    return MaterialApp(
      title: 'Homework #21',
      theme: ThemeData(primarySwatch: Colors.deepPurple, useMaterial3: true),
      home: isAuth ? const MovieListScreen() : const LoginScreen(),
    );
  }
}

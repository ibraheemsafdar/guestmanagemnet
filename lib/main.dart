import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'providers/category_provider.dart';
import 'providers/expense_provider.dart';
import 'screens/home_screen.dart';
import 'screens/guide_screen.dart'; // ✅ Your PDF guide screen

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final isFirstTime = prefs.getBool('isFirstTime') ?? true;

  runApp(WeddingGuestApp(isFirstTime: isFirstTime));
}

class WeddingGuestApp extends StatelessWidget {
  final bool isFirstTime;
  const WeddingGuestApp({super.key, required this.isFirstTime});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CategoryProvider()),
        ChangeNotifierProvider(create: (_) => ExpenseProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Wedding Guest Manager',
        theme: ThemeData(
          primarySwatch: Colors.red,
        ),
        home: isFirstTime ? const FirstTimeWrapper() : const HomeScreen(),
      ),
    );
  }
}

/// Wrapper to show guide and mark first launch complete
class FirstTimeWrapper extends StatelessWidget {
  const FirstTimeWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration.zero, () async {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isFirstTime', false);
    });

    return const GuideScreen(); // Show your PDF guide here
  }
}

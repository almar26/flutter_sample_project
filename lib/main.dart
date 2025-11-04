import 'package:final_project_app/providers/cart_provider.dart';
import 'package:final_project_app/screens/cart_screen.dart';
import 'package:final_project_app/screens/home_screen.dart';
import 'package:final_project_app/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  // runApp(const MainApp());
  runApp(
    ChangeNotifierProvider(create: (_) => CartProvider(), child: MainApp()),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      //theme: ThemeData(primarySwatch: Colors.deepOrange, useMaterial3: false),
      initialRoute: '/',
      routes: {
        '/': (context) => LoginScreen(),
        '/home': (context) => HomeScreen(),
        '/cart': (context) => CartScreen(),
      },
      //home: LoginScreen(),
    );
  }
}

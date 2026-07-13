import 'package:flutter/material.dart';
import 'package:jewellery_store/screens/home_screen.dart';
import 'package:jewellery_store/screens/login_screen.dart';
import 'package:jewellery_store/screens/signup_screen.dart';
import 'package:jewellery_store/screens/product_details_screen.dart';
import 'package:jewellery_store/screens/cart_screen.dart';
import 'package:jewellery_store/theme.dart';

void main() {
  // The main() function is the entry point of every Dart program.
  // runApp starts the Flutter app by painting the root widget to the screen.
  runApp(const SoniJewellersApp());
}

/// The root widget of our Soni Jewellers application.
/// It is a [StatelessWidget] because the configuration of the application itself
/// does not change dynamically (like the theme or application routing table).
class SoniJewellersApp extends StatelessWidget {
  const SoniJewellersApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp is the root widget that configures Material Design settings,
    // including routing, theme, and localization support.
    return MaterialApp(
      title: 'Soni Jewellers',
      
      // Hides the default red "DEBUG" sash banner in the top-right corner of the app
      debugShowCheckedModeBanner: false,
      
      // Applies our custom premium gold-and-grey theme
      theme: AppTheme.lightTheme,
      
      // Specifies the screen that should load first when the app starts
      initialRoute: '/login',
      
      // Named routes make navigation code clean and decoupled from concrete classes.
      // Navigator.pushNamed(context, '/routeName') matches these key-value pairs.
      routes: {
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignUpScreen(),
        '/home': (context) => const HomeScreen(),
        '/details': (context) => const ProductDetailsScreen(),
        '/cart': (context) => const CartScreen(),
      },
    );
  }
}

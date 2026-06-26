import 'package:flutter/material.dart';
import 'package:snackbar/Screens/shopping_cart_screen.dart';

void main() {
  runApp(const SnackBar());
}

class SnackBar extends StatelessWidget {
  const SnackBar({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ShoppingCartScreen(),
    );
  }
}
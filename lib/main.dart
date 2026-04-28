import 'package:flutter/material.dart';

import 'ui/app/cardmate_app.dart';

void main() {
  runApp(const CardmateApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => const CardmateApp();
}

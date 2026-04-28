import 'package:flutter/material.dart';

import 'card_shell.dart';

class CardBack extends StatelessWidget {
  const CardBack({super.key});

  @override
  Widget build(BuildContext context) {
    return const CardShell(
      child: Image(
        image: AssetImage('assets/images/ui/card_back.jpg'),
        fit: BoxFit.cover,
      ),
    );
  }
}

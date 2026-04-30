import 'package:flutter/material.dart';

class RuleParchment extends StatelessWidget {
  final String text;

  const RuleParchment({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        image: const DecorationImage(
          image: AssetImage('assets/images/ui/parchment_rule_panel.jpg'),
          fit: BoxFit.cover,
        ),
        border: Border.all(color: const Color(0xFF8B6A31), width: 1.5),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Text(
            text,
            textAlign: TextAlign.center,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Color(0xFF17110D),
              fontSize: 14,
              height: 1.2,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}

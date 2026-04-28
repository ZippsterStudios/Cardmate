import 'package:flutter/material.dart';

class ActiveRuleBadge extends StatelessWidget {
  const ActiveRuleBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: const Color(0xFF4B1713),
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: const Color(0xFFD6A84B)),
        ),
        child: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 22, vertical: 4),
          child: Text(
            'ACTIVE RULE',
            style: TextStyle(
              color: Color(0xFFF5EBD5),
              fontWeight: FontWeight.w800,
              letterSpacing: 0,
            ),
          ),
        ),
      ),
    );
  }
}

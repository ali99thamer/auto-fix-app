import 'package:flutter/material.dart';

class AnimatedIndicator extends StatelessWidget {
  final bool isActive;
  const AnimatedIndicator({required this.isActive, super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 250),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        color: isActive ? Theme.of(context).colorScheme.primary : Colors.grey,
      ),
      width: isActive ? 30 : 10,
      height: 10,
    );
  }
}

import 'package:flutter/material.dart';

class OnboardingIndicator extends StatelessWidget {
  final int length;
  final int currentIndex;

  const OnboardingIndicator({
    super.key,
    required this.length,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: List.generate(
          length,
          (i) => AnimatedContainer(
            duration: const Duration(milliseconds: 1),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            height: 8,
            width: currentIndex == i ? 28 : 8,
            decoration: BoxDecoration(
              color: currentIndex == i
                  ? Color(0xFF949EFF)
                  : Colors.grey.shade300,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
      ),
    );
  }
}

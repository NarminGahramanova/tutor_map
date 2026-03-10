import 'package:flutter/material.dart';

class MentorStepper extends StatelessWidget {
  final int current; 
  const MentorStepper({super.key, required this.current});

  @override
  Widget build(BuildContext context) {
    const active = Color(0xFF949EFF);
    const deactive = Color(0xFFD9D9D9);

    Widget circle({
      required bool isDone,
      required bool isActive,
      required String text,
    }) {
      final bg = (isDone || isActive) ? active : deactive;
      return Container(
        width: 34,
        height: 34,
        decoration: const BoxDecoration(shape: BoxShape.circle),
        alignment: Alignment.center,
        child: DecoratedBox(
          decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
          child: SizedBox(
            width: 34,
            height: 34,
            child: Center(
              child: isDone
                  ? const Icon(Icons.check, size: 18, color: Colors.white)
                  : Text(
                      text,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
            ),
          ),
        ),
      );
    }

    Widget line(bool isActiveLine) {
      return Expanded(
        child: Container(
          height: 2,
          margin: const EdgeInsets.symmetric(horizontal: 8),
          color: isActiveLine ? active : deactive,
        ),
      );
    }

    return Row(
      children: [
        circle(isDone: current > 1, isActive: current == 1, text: '1'),
        line(current > 1),
        circle(isDone: current > 2, isActive: current == 2, text: '2'),
        line(current > 2),
        circle(isDone: current > 3, isActive: current == 3, text: '3'),
        line(current > 3),
        circle(isDone: current > 4, isActive: current == 4, text: '4'),
      ],
    );
  }
}

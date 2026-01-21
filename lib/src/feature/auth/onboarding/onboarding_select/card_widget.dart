import 'package:flutter/material.dart';
import 'package:tutotmap/src/feature/auth/onboarding/onboarding_select/data/model/onboarding_select_data.dart';

class CardWidget extends StatelessWidget {

   final OnboardingSelectData data;
   final bool isSelected;
   final VoidCallback?onTap;

  const CardWidget({
    super.key, 
    required this.data, 
    required this.isSelected, 
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color:Color(0xFFF4F5FF),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? data.color : Colors.transparent,
            width: 2,
          ),
           ),
          child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.topLeft,
              child: Icon(Icons.info_outline, size: 18),
            ),

            const Spacer(),
            Center(
              child: Image.asset(
                data.imagePath,
                height: 90,
               
              ),
            ),
            const Spacer(),

            Text(
              data.title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
              textAlign: TextAlign.end,
            ),

            const SizedBox(height: 6),

            Text(
              data.description,
              style: TextStyle(
                fontSize: 8,
                color: Colors.grey.shade700,
              ),
            ),],
      ),
    ),);
  }
}

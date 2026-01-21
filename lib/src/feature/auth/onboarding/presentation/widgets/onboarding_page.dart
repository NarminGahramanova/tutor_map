import 'package:flutter/material.dart';
import 'package:tutotmap/src/feature/auth/onboarding/data/model/nboarding_page_data.dart';
import 'package:tutotmap/src/feature/auth/onboarding/presentation/widgets/onboarding_indicator.dart';

class OnboardingPage extends StatelessWidget {
  final OnboardingPageData page;
  final int length;
  final int currentIndex;

  const OnboardingPage({
    super.key,
    required this.page,
    required this.length,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            page.imagePath,
            height: 280,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 12),
          OnboardingIndicator(
            length: length,
            currentIndex: currentIndex,
          ),
          const SizedBox(height: 24),
          Text(
            page.title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.start,
          ),
          const SizedBox(height: 12),
          Text(
            page.description,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
           textAlign: TextAlign.start,
          )
        ],
      ),
    );
  }
}

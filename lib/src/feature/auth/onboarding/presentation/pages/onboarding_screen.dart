import 'package:flutter/material.dart';
import 'package:tutotmap/src/feature/auth/onboarding/data/model/nboarding_page_data.dart';
import 'package:tutotmap/src/feature/auth/onboarding/presentation/widgets/onboarding_button.dart';
import 'package:tutotmap/src/feature/auth/onboarding/presentation/widgets/onboarding_page.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final pageController = PageController();
    final currentPage = ValueNotifier<int>(0);
    final pages = [
      const OnboardingPageData(
        title: 'Təhsilin yeni standartı',
        description: 'Bilik, keyfiyyət və rahatlıq bir platformada',
        imagePath: 'assets/images/onboarding2.png',
      ),
      const OnboardingPageData(
        title: 'Birlikdə daha irəli',
        description: 'Komanda ilə birgə öyrənin',
        imagePath: 'assets/images/onboarding1.png',
      ),
    ];
    return Scaffold(
      body: SafeArea(
        child: ValueListenableBuilder<int>(
          valueListenable: currentPage,
          builder: (context, index, _) {
            return Column(
              children: [
                Expanded(
                  child: PageView.builder(
                    controller: pageController,
                    itemCount: pages.length,
                    onPageChanged: (i) => currentPage.value = i,
                    itemBuilder: (_, i) => OnboardingPage(
                      page: pages[i],
                      length: pages.length,
                      currentIndex: index,
                    ),
                  ),
                ),
                OnboardingButton(
                  isLast: index == pages.length - 1,
                  onNext: () {
                    if (index < pages.length - 1) {
                      pageController.nextPage(
                        duration: const Duration(milliseconds: 1000),
                        curve: Curves.linear,
                      );
                    } 
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

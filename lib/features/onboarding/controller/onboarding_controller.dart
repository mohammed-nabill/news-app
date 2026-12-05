import 'package:flutter/material.dart';
import 'package:news_app/features/onboarding/models/onboarding_model.dart';

class OnboardingController with ChangeNotifier {
  int currentIndex = 0;
  final PageController pageController = PageController();

  bool get lastPage => currentIndex == OnboardingModel.onboardingList.length - 1;

  Future<void> nextPage() async {
    if (!pageController.hasClients || lastPage) return;
    await pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  Future<void> skipToLastPage() async {
    if (!pageController.hasClients || lastPage) return;
    await pageController.animateToPage(
      OnboardingModel.onboardingList.length - 1,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  void onPageChanged(int index) {
    currentIndex = index;
    notifyListeners();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}

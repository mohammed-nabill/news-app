// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:news_app/features/onboarding/models/onboarding_model.dart';
import 'package:news_app/features/onboarding/onboarding_screen.dart';

void main() {
  testWidgets('onboarding Next advances across pages without overflow', (
    WidgetTester tester,
  ) async {
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    tester.view.physicalSize = const Size(375, 667);
    tester.view.devicePixelRatio = 1;

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 832),
        builder: (_, _) => const MaterialApp(home: OnboardingScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(OnboardingModel.onboardingList.first.title), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text(OnboardingModel.onboardingList[1].title), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text(OnboardingModel.onboardingList[2].title), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
  });
}

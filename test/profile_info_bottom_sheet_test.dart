import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:news_app/features/profile/bottom_sheet/profile_info_bottom_sheet.dart';

void main() {
  testWidgets('profile details save validates, persists, and closes', (
    WidgetTester tester,
  ) async {
    String? savedName;
    String? savedEmail;

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 832),
        builder: (_, _) =>
            MaterialApp(home: Scaffold(body: ProfileInfoBottomSheet())),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), 'Updated User');
    await tester.enterText(
      find.byType(TextFormField).at(1),
      'updated@example.com',
    );
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(savedName, 'Updated User');
    expect(savedEmail, 'updated@example.com');
    expect(find.text('Profile Info'), findsNothing);
  });
}

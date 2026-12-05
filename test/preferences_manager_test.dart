import 'package:flutter_test/flutter_test.dart';
import 'package:news_app/core/data_source/local_data/preferences_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('reads legacy string values for boolean preferences', () async {
    SharedPreferences.setMockInitialValues({
      'is_logged_in': 'true',
      'other_value': 'not-a-bool',
    });

    final preferences = PreferencesManager();
    await preferences.init();

    expect(preferences.getBool('is_logged_in'), isTrue);
    expect(preferences.getBool('other_value'), isNull);
    await expectLater(preferences.init(), completes);
  });
}

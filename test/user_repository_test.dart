import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:news_app/core/data_source/local_data/user_repository.dart';
import 'package:news_app/core/models/user_model.dart';

void main() {
  test('profile update persists changes and preserves the password', () async {
    final directory = await Directory.systemTemp.createTemp('news-app-hive-');
    final repository = UserRepository();
    await repository.saveUser(
      UserModel(name: 'Test User', email: 'old@example.com', password: 'pass'),
    );

    await repository.updateUser(
      name: 'Updated User',
      email: 'updated@example.com',
    );

    final savedUser = repository.getUser();
    expect(savedUser?.name, 'Updated User');
    expect(savedUser?.email, 'updated@example.com');
    expect(savedUser?.password, 'pass');

    await repository.userBox.close();
    await directory.delete(recursive: true);
  });
}

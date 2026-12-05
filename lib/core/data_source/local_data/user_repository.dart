import 'package:hive_ce_flutter/adapters.dart';
import 'package:news_app/core/models/user_model.dart';

class UserRepository {
  UserRepository._internal();

  static final UserRepository _instance = UserRepository._internal();

  factory UserRepository() => _instance;

  Box<UserModel>? _userBox;
  static const String _userboxName = 'userBox';
  static const String _currentUser = 'currentUser';

  Future<void> init() async {
    await Hive.initFlutter();
    if (!Hive.isAdapterRegistered(UserModelAdapter().typeId)) {
      Hive.registerAdapter(UserModelAdapter());
    }
    _userBox = Hive.isBoxOpen(_userboxName)
        ? Hive.box<UserModel>(_userboxName)
        : await Hive.openBox<UserModel>(_userboxName);
  }

  Box<UserModel> get userBox {
    if (_userBox == null) {
      throw Exception('UserRepository is not initialized.');
    }
    return _userBox!;
  }

  Future<void> saveUser(UserModel user) async {
    await userBox.put(_currentUser, user);
  }

  UserModel? getUser() => userBox.get(_currentUser);

  deleteUser() async {
    await userBox.delete(_currentUser);
  }

  clearUserBox() async {
    await userBox.clear();
  }

  Future<void> updateUser({
    String? name,
    String? email,
    String? password,
    String? country,
  }) async {
    final UserModel? currentUser = getUser();
    if (currentUser != null) {
      final updatedUser = currentUser.copyWith(
        name: name,
        email: email,
        password: password,
        country: country,
      );
      await saveUser(updatedUser);
    }
  }

  String? loginUser({required String email, required String password}) {
    final UserModel? currentUser = getUser();
    if (currentUser == null) {
      return "User not found Please Sign Up";
    }
    if (currentUser.email != email || currentUser.password != password) {
      return "Invalid email or password";
    } else {
      return null;
    }
  }

  Future<String?> signUpUser({
    required String name,
    required String email,
    required String password,
  }) async {
    final UserModel? currentUser = getUser();
    if (currentUser != null) {
      return "User already exists";
    } else {
      final newUser = UserModel(name: name, email: email, password: password);
      await saveUser(newUser);
      return null;
    }
  }
}

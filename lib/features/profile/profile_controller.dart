import 'dart:io';

import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:news_app/core/data_source/local_data/user_repository.dart';
import 'package:news_app/core/mixins/safe_notify_mixin.dart';
import 'package:path_provider/path_provider.dart';

import '../../core/data_source/local_data/preferences_manager.dart';
import '../../core/models/user_model.dart';

class ProfileController with ChangeNotifier, SafeNotifyMixin {
  String? userImage;
  String userName = '';
  XFile? selectedImage;
  Country? country;
  String? countryName;

  void init() {
    loadData();
  }

  Future<void> saveImage(XFile file) async {
    final appDir = await getApplicationDocumentsDirectory();
    final newFile = await File(file.path).copy('${appDir.path}/${file.name}');
    await PreferencesManager().setString("userImage", newFile.path);
    userImage = newFile.path;
    safeNotify();
  }

  void loadData() {
    final savedImage = PreferencesManager().getString("userImage");
    userImage = savedImage != null && File(savedImage).existsSync()
        ? savedImage
        : null;
    final UserModel? user = UserRepository().getUser();
    userName = user?.name ?? "";
    countryName = user?.country;
    safeNotify();
  }

  Future<void> pickImage(ImageSource source) async {
    final image = await ImagePicker().pickImage(source: source);
    if (image == null) return;
    selectedImage = image;
    await saveImage(image);
  }

  Future<void> saveCountry(Country country) async {
    await UserRepository().updateUser(country: country.name);
    countryName = country.name;
    safeNotify();
  }
}

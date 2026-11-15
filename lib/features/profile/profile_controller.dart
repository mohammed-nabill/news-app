import 'dart:io';

import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:news_app/core/mixins/safe_notify_mixin.dart';
import 'package:path_provider/path_provider.dart';

import '../../core/data_source/local_data/preferences_manager.dart';

class ProfileController with ChangeNotifier, SafeNotifyMixin {
  String? userImage;
  late String userName;
  XFile? selectedImage;
  Country? country;
  String? countryName;

  void init() {
    loadData();
  }

  Future<void> saveImage(XFile file) async {
    final appDir = await getApplicationDocumentsDirectory();
    final newFile = await File(file.path).copy('${appDir.path}/${file.name}');
    PreferencesManager().setString("userImage", newFile.path);
    userImage = newFile.path;
    safeNotify();
  }

  void loadData() {
    userImage = PreferencesManager().getString("userImage");
    userName = PreferencesManager().getString("user_name") ?? "";
    countryName = PreferencesManager().getString("country");
    safeNotify();
  }

  Future<void> pickImage(ImageSource source) async {
    selectedImage = await ImagePicker().pickImage(source: source);
    if (selectedImage == null) return;
    await saveImage(selectedImage!);
  }

  void saveCountry(Country country) {
    PreferencesManager().setString("country", country.name);
    countryName = country.name;
    safeNotify();
  }
}

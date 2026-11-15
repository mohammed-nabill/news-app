import 'package:flutter/material.dart';
import 'package:news_app/core/constants/app_sizes.dart';
import 'package:news_app/core/data_source/local_data/preferences_manager.dart';

import '../../../core/widgets/custom_text_form_field.dart';

class ProfileInfoBottomSheet extends StatefulWidget {
  const ProfileInfoBottomSheet({super.key});

  @override
  State<ProfileInfoBottomSheet> createState() => _ProfileInfoBottomSheetState();
}

class _ProfileInfoBottomSheetState extends State<ProfileInfoBottomSheet> {
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final GlobalKey<FormState> _key = GlobalKey();

  bool isValidEmail(String email) {
    final emailRegex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');
    return emailRegex.hasMatch(email);
  }

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    userNameController.text = PreferencesManager().getString("user_name") ?? "";
    emailController.text = PreferencesManager().getString("email") ?? "";
  }

  Future<void> _saveData() async {
    if (_key.currentState?.validate() ?? false) {
      await PreferencesManager().setString(
        "user_name",
        userNameController.text,
      );
      await PreferencesManager().setString("email", emailController.text);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: BoxDecoration(
        color: Color(0xFFF5F5F5),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(AppSizes.r16),
          topRight: Radius.circular(AppSizes.r16),
        ),
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(AppSizes.w16),
          child: Form(
            key: _key,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: AppSizes.w32,
                    height: AppSizes.h4,
                    decoration: BoxDecoration(color: Color(0xFF363636)),
                  ),
                ),
                SizedBox(height: AppSizes.h24),
                Text(
                  "Profile Info",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                SizedBox(height: AppSizes.h24),
                CustomTextFormField(
                  hintText: 'Ahmed',
                  controller: userNameController,
                  title: 'User Name',
                  validator: (String? value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your name";
                    }
                  },
                ),
                SizedBox(height: AppSizes.h12),
                CustomTextFormField(
                  hintText: 'ahmed@gmail.com',
                  controller: emailController,
                  title: 'Email',
                  validator: (String? value) {
                    if (value == null || value.isEmpty) {
                      return "Please Enter Email";
                    } else {
                      if (!isValidEmail(value)) {
                        return "Please Enter Valid Email";
                      }
                    }
                  },
                ),
                SizedBox(height: AppSizes.h24),
                ElevatedButton(
                  onPressed: () {
                    _saveData();
                  },
                  child: Text("Save"),
                ),
                SizedBox(height: AppSizes.h12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

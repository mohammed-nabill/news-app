import 'dart:io';

import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:news_app/features/auth/login_screen.dart';
import 'package:news_app/features/profile/profile_controller.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_sizes.dart';
import '../../core/data_source/local_data/preferences_manager.dart';
import '../../core/widgets/custom_svg_picture.dart';
import 'bottom_sheet/profile_info_bottom_sheet.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (BuildContext context) => ProfileController()..init(),
      child: Consumer<ProfileController>(
        builder: (context, ProfileController controller, _) {
          final userImage = controller.userImage;
          return Scaffold(
            appBar: AppBar(title: Text("Profile"), centerTitle: true),
            body: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: AppSizes.w16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: AppSizes.h28),
                  Center(
                    child: Column(
                      children: [
                        Stack(
                          alignment: Alignment.bottomRight,
                          children: [
                            CircleAvatar(
                              backgroundImage: userImage == null
                                  ? AssetImage('assets/images/person.png')
                                  : FileImage(File(userImage)),
                              radius: AppSizes.r60,
                              backgroundColor: Colors.transparent,
                            ),
                            GestureDetector(
                              onTap: () => _showImageSourceDialog(context),
                              child: Container(
                                height: AppSizes.h45,
                                width: AppSizes.w45,
                                decoration: BoxDecoration(
                                  color: Color(0xFFFFFFFF),
                                  borderRadius: BorderRadius.circular(
                                    AppSizes.r100,
                                  ),
                                ),
                                child: Icon(Icons.camera_alt_outlined),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: AppSizes.h8),
                        Text(
                          controller.userName,
                          style: Theme.of(context).textTheme.labelLarge,
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: AppSizes.h48),
                  _buildListTile(
                    path: 'assets/images/personal_info.svg',
                    title: 'Personal Info',
                    onTap: () {
                      showModalBottomSheet(
                        backgroundColor: Colors.transparent,
                        isScrollControlled: true,
                        context: context,
                        builder: (context) {
                          return ProfileInfoBottomSheet();
                        },
                      ).then((value) {
                        controller.loadData();
                      });
                    },
                  ),
                  _buildListTile(
                    path: 'assets/images/language.svg',
                    title: 'Language',
                    onTap: () {},
                  ),
                  _buildListTile(
                    path: 'assets/images/country.svg',
                    title: controller.countryName ?? 'Country',
                    onTap: () {
                      showCountryPicker(
                        countryListTheme: CountryListThemeData(
                          textStyle: Theme.of(context).textTheme.titleMedium,
                        ),

                        context: context,
                        onSelect: (Country country) {
                          controller.saveCountry(country).catchError((
                            Object error,
                          ) {
                            if (!context.mounted) return;
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Could not save country: $error'),
                              ),
                            );
                          });
                        },
                      );
                    },
                  ),
                  _buildListTile(
                    path: 'assets/images/terms_conditions.svg',
                    title: 'Terms & Conditions',
                    onTap: () {},
                  ),
                  _buildListTile(
                    path: 'assets/images/logout.svg',
                    title: 'Logout',
                    onTap: () async {
                      await PreferencesManager().clear();
                      if (!context.mounted) return;
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                        (route) => false,
                      );
                    },
                    color: Theme.of(context).primaryColor,
                    divider: false,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _showImageSourceDialog(BuildContext parentContext) {
    final controller = parentContext.read<ProfileController>();
    showDialog(
      context: parentContext,
      builder: (dialogContext) {
        return SimpleDialog(
          title: Text(
            'Choose Image Source',
            style: Theme.of(dialogContext).textTheme.titleMedium,
          ),
          children: [
            SimpleDialogOption(
              onPressed: () async {
                Navigator.pop(dialogContext);
                try {
                  await controller.pickImage(ImageSource.camera);
                } catch (error) {
                  if (!parentContext.mounted) return;
                  ScaffoldMessenger.of(parentContext).showSnackBar(
                    SnackBar(content: Text('Could not select image: $error')),
                  );
                }
              },
              padding: EdgeInsets.all(AppSizes.w16),
              child: Row(
                children: [
                  Icon(Icons.camera_alt_outlined),
                  SizedBox(width: AppSizes.w8),
                  Text(
                    "Camera",
                    style: Theme.of(dialogContext).textTheme.titleSmall,
                  ),
                ],
              ),
            ),
            SimpleDialogOption(
              onPressed: () async {
                Navigator.pop(dialogContext);
                try {
                  await controller.pickImage(ImageSource.gallery);
                } catch (error) {
                  if (!parentContext.mounted) return;
                  ScaffoldMessenger.of(parentContext).showSnackBar(
                    SnackBar(content: Text('Could not select image: $error')),
                  );
                }
              },
              padding: EdgeInsets.all(AppSizes.w16),
              child: Row(
                children: [
                  Icon(Icons.photo),
                  SizedBox(width: AppSizes.w8),
                  Text(
                    "Gallery",
                    style: Theme.of(dialogContext).textTheme.titleSmall,
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildListTile({
    required String path,
    required String title,
    required Function() onTap,
    Color color = const Color(0xFF161F1B),
    bool divider = true,
  }) {
    return Column(
      children: [
        ListTile(
          onTap: () => onTap(),
          leading: CustomSvgPicture.withoutColor(
            path: path,
            height: AppSizes.h18,
            width: AppSizes.w18,
          ),
          title: Text(title, style: TextStyle(color: color)),
          trailing: CustomSvgPicture.withoutColor(
            path: 'assets/images/right_arrow.svg',
            height: AppSizes.h16,
            width: AppSizes.w16,
          ),
          contentPadding: EdgeInsets.zero,
        ),
        if (divider) Divider(color: Colors.grey.shade500),
      ],
    );
  }
}

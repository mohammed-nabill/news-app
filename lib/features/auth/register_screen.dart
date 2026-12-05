import 'package:flutter/material.dart';
import 'package:news_app/features/main/main_screen.dart';

import '../../core/constants/app_sizes.dart';
import '../../core/data_source/local_data/preferences_manager.dart';
import '../../core/data_source/local_data/user_repository.dart';
import '../../core/widgets/custom_text_form_field.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

  final TextEditingController userNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey();

  bool isValidEmail(String email) {
    final emailRegex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');
    return emailRegex.hasMatch(email);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          color: Color(0xFFE7E7E7),
          image: DecorationImage(
            image: AssetImage("assets/images/background.png"),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(AppSizes.w16),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Center(
                          child: Image.asset(
                            "assets/images/logo.png",
                            height: AppSizes.h45,
                          ),
                        ),
                        SizedBox(height: AppSizes.h24),
                        Text(
                          "Welcome to Newts",
                          style: Theme.of(context).textTheme.displaySmall,
                        ),
                        SizedBox(height: AppSizes.h16),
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
                        SizedBox(height: AppSizes.h16),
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
                        SizedBox(height: AppSizes.h12),
                        CustomTextFormField(
                          hintText: '*************',
                          controller: passwordController,
                          title: 'Password',
                          obscureText: true,
                          validator: (String? value) {
                            if (value == null || value.isEmpty) {
                              return "Please Enter Password";
                            }
                          },
                        ),
                        SizedBox(height: AppSizes.h12),
                        CustomTextFormField(
                          hintText: '*************',
                          controller: confirmPasswordController,
                          title: 'Confirm Password',
                          obscureText: true,
                          validator: (String? value) {
                            if (value == null || value.isEmpty) {
                              return "Please Enter Password";
                            }
                          },
                        ),
                        SizedBox(height: AppSizes.h20),
                        SizedBox(
                          width: double.infinity,
                          height: AppSizes.h48,
                          child: ElevatedButton(
                            onPressed: () async {
                              if (_formKey.currentState?.validate() ?? false) {
                                final String? loginError =
                                    await UserRepository().signUpUser(
                                      name: userNameController.text,
                                      email: emailController.text,
                                      password: passwordController.text,
                                    );
                                if (!context.mounted) return;
                                if (loginError != null) {
                                  // Handle sign-up error
                                  showDialog(
                                    context: context,
                                    builder: (context) => AlertDialog(
                                      title: Text("Sign Up Error"),
                                      content: Text(
                                        loginError,
                                        style: Theme.of(
                                          context,
                                        ).textTheme.titleMedium,
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () {
                                            Navigator.of(context).pop();
                                          },
                                          child: Text("OK"),
                                        ),
                                      ],
                                    ),
                                  );
                                } else {
                                  // Sign-up successful
                                  await PreferencesManager().setBool(
                                    "is_logged_in",
                                    true,
                                  );
                                  if (!context.mounted) return;
                                  Navigator.pushAndRemoveUntil(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => MainScreen(),
                                    ),
                                    (route) => false,
                                  );
                                }
                              }
                            },
                            child: Text("Sign Up"),
                          ),
                        ),
                        SizedBox(height: AppSizes.h35),
                        Wrap(
                          alignment: WrapAlignment.center,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: AppSizes.w8,
                          children: <Widget>[
                            Text(
                              "Have an account ?",
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.pop(context);
                              },
                              child: Text(
                                "Sign In",
                                style: Theme.of(context).textTheme.titleLarge!
                                    .copyWith(
                                      color: Theme.of(context).primaryColor,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

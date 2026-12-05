import 'package:flutter/material.dart';
import 'package:news_app/core/data_source/local_data/user_repository.dart';
import 'package:news_app/features/auth/register_screen.dart';
import 'package:news_app/features/main/main_screen.dart';

import '../../core/constants/app_sizes.dart';
import '../../core/data_source/local_data/preferences_manager.dart';
import '../../core/widgets/custom_text_form_field.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isValidEmail(String email) {
    final emailRegex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');
    return emailRegex.hasMatch(email);
  }

  // bool isValidPassword(String password) {
  //   final passwordRegex = RegExp(
  //     r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$',
  //   );
  //   return passwordRegex.hasMatch(password);
  // }

  final GlobalKey<FormState> _formKey = GlobalKey();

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

          child: Form(
            key: _formKey,
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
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
                          hintText: 'usama@gmail.com',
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
                            // else {
                            //   if (!isValidPassword(value)) {
                            //     return "Please Enter Valid Password";
                            //   }
                            // }
                          },
                        ),
                        SizedBox(height: AppSizes.h20),
                        SizedBox(
                          width: double.infinity,
                          height: AppSizes.h48,
                          child: ElevatedButton(
                            onPressed: () async {
                              if (_formKey.currentState?.validate() ?? false) {
                                final String? loginError = UserRepository()
                                    .loginUser(
                                      email: emailController.text,
                                      password: passwordController.text,
                                    );
                                if (loginError == null) {
                                  await PreferencesManager().setBool(
                                    "is_logged_in",
                                    true,
                                  );
                                  if (!context.mounted) return;
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => MainScreen(),
                                    ),
                                  );
                                } else {
                                  if (!context.mounted) return;
                                  showDialog(
                                    context: context,
                                    builder: (context) => AlertDialog(
                                      title: Text("Login Error"),
                                      content: Text(
                                        loginError,
                                        style: Theme.of(
                                          context,
                                        ).textTheme.titleMedium,
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () {
                                            Navigator.pop(context);
                                          },
                                          child: Text("OK"),
                                        ),
                                      ],
                                    ),
                                  );
                                }
                              }
                            },
                            child: Text("Sign In"),
                          ),
                        ),
                        SizedBox(height: AppSizes.h35),
                        Wrap(
                          alignment: WrapAlignment.center,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: AppSizes.w8,
                          children: <Widget>[
                            Text(
                              "Don’t have an account ?",
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => RegisterScreen(),
                                  ),
                                );
                              },
                              child: Text(
                                "Sign Up",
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
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

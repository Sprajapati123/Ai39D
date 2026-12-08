import 'dart:math';

import 'package:ai39d/constants/app_images.dart';
import 'package:ai39d/view/dashboard_screen.dart';
import 'package:ai39d/model/user_model.dart';
import 'package:ai39d/view/forget_password_screen.dart';
import 'package:ai39d/view/registration_screen.dart';
import 'package:ai39d/viewmodel/user_view_model.dart';
import 'package:ai39d/widgets/social_media_card.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();

  bool visibility = false;

  setData(String uid) async {
    // Obtain shared preferences.
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    await prefs.setString('userId', uid);
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<UserViewModel>();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.transparent),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Text("Sign In")),
            SizedBox(height: 100),

            // Text("Email"),
            SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: SocialMediaCard(label: "Facebook", image: fbImage),
                ),
                Expanded(
                  child: SocialMediaCard(label: "Google", image: googleImage),
                ),
              ],
            ),
            SizedBox(height: 20),
            TextFormField(
              controller: emailController,
              decoration: InputDecoration(
                hint: Text("abc@gmail.com"),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(width: 1, color: Colors.transparent),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(width: 1, color: Colors.blue),
                ),
                filled: true,
                fillColor: Colors.grey.shade200,
              ),
            ),
            SizedBox(height: 20),
            TextFormField(
              controller: passController,
              obscureText: visibility,
              decoration: InputDecoration(
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      visibility = !visibility;
                    });
                  },
                  icon: Icon(
                    visibility == true
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                ),
                hint: Text("*******"),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(width: 1, color: Colors.transparent),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(width: 1, color: Colors.blue),
                ),
                filled: true,
                fillColor: Colors.grey.shade200,
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ForgetPasswordScreen(),
                  ),
                );
              },
              child: Text("Forget password"),
            ),

            vm.loading == true
                ? CircularProgressIndicator()
                : SizedBox(
                    height: 50,
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () async {
                        final success = await vm.login(
                          emailController.text,
                          passController.text,
                        );
                        if (success) {
                          //navigate to dashboard
                          // ? : - if else
                          //   ?? -  if null
                          setData(vm.userId ?? "");
                          Fluttertoast.showToast(msg: "login success");

                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DashboardScreen(),
                            ),
                          );
                        } else {
                          Fluttertoast.showToast(msg: vm.error.toString());
                        }
                      },
                      child: Text("Sign In"),
                    ),
                  ),

            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => RegistrationScreen(name: "sandis"),
                  ),
                );
              },
              child: Text("Don't have an account? Sign UP"),
            ),
          ],
        ),
      ),
    );
  }
}

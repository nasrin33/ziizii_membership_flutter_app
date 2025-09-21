// ignore_for_file: use_build_context_synchronously

import 'dart:convert';

import 'package:flutter/material.dart';

import 'package:http/http.dart' as http;
import 'package:scanner/Utils/utils.dart';
import 'package:scanner/Views/home_page.dart';
import 'package:scanner/Views/verify_otp.dart';
import 'package:scanner/Widgets/round_button.dart';
import 'package:scanner/urls.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController phoneController = TextEditingController();

  bool loading = false;
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Form(
                key: _formKey,
                child: Column(
                  children: [
                    const Text(
                      "Login",
                      style: TextStyle(fontSize: 35),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    TextFormField(
                      keyboardType: TextInputType.phone,
                      controller: phoneController,
                      decoration: const InputDecoration(
                          labelText: "Phone",
                          border: OutlineInputBorder(),
                          suffixIcon: Icon(Icons.phone)),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Enter Phone Number';
                        }

                        return null;
                      },
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                  ],
                )),
            const SizedBox(
              height: 30,
            ),
            RoundButton(
              title: 'Login',
              loading: loading,
              onTap: () {
                if (_formKey.currentState!.validate()) {
                  logIn(context);

                  // print("logged");
                  // MaterialPageRoute(builder: (context) => const HomePage());
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  void logIn(BuildContext context) async {
    setState(() {
      loading = true;
    });

    // Body data
    Map<String, String> body = {
      'phone_number': phoneController.text.toString()
    };

    // Headers
    Map<String, String> headers = {
      'Content-Type': 'application/json',
      'Accept': '*/*',
    };

    try {
      final response = await http.post(
        Uri.parse(Appurl.login),
        headers: headers,
        body: jsonEncode(body),
      );

      print("after response");
      Utils().toastMessage("after response");

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body.toString());
        print("response");

        if (data['success'] == true) {
          final prefs = await SharedPreferences.getInstance();
          prefs.setString("phone", phoneController.text.toString());

          Utils().toastMessage("success");

          Navigator.push(context,
              MaterialPageRoute(builder: (context) => const VerifyOTP()));
        } else {
          Utils().toastMessage(data['message']);
        }
      }

      setState(() {
        loading = false;
      });
    } catch (e) {
      print(e.toString());
    }
  }
}

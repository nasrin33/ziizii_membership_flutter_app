import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:scanner/Utils/utils.dart';
import 'package:scanner/Views/home_page.dart';
import 'package:scanner/Views/outlet_page.dart';
import 'package:scanner/Widgets/round_button.dart';
import 'package:scanner/urls.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';


class VerifyOTP extends StatefulWidget {
  const VerifyOTP({super.key});

  @override
  State<VerifyOTP> createState() => _VerifyOTPState();
}

class _VerifyOTPState extends State<VerifyOTP> {

  TextEditingController otpController = TextEditingController();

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
                      "Verify OTP",
                      style: TextStyle(fontSize: 35),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    TextFormField(
                      keyboardType: TextInputType.number,
                      controller: otpController,
                      decoration: const InputDecoration(
                          labelText: "OTP",
                          border: OutlineInputBorder(),
                          suffixIcon: Icon(Icons.numbers)),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Enter OTP';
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
              title: 'Verify OTP',
              loading: loading,
              onTap: () {
                if (_formKey.currentState!.validate()) {
                  verifyOtp(context);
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


  void verifyOtp(BuildContext context) async {
    setState(() {
      loading = true;
    });

      final phone = await getPhone()?? '';

   
    // Body data
    Map<String, String> body = {
      
      'phone_number': phone,
      'otp': otpController.text

    };

    // Headers
    Map<String, String> headers = {
      'Content-Type': 'application/json',
      'Accept': '*/*',
    };

    try {
      final response = await http.post(
        Uri.parse(Appurl.verify_otp),
        headers: headers,
        body: jsonEncode(body),
      );

      print("after response");

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body.toString());
        print("response");

        if (data.containsKey('token') && data['token'].toString().isNotEmpty) {
          print("if condition");
          final prefs = await SharedPreferences.getInstance();
          prefs.setBool("isLoggedIn", true);
          prefs.setString("token", data['token']);
          // Utils().toastMessage(data['success']['message']);

          if (!mounted) return;

           Navigator.push(context,
              MaterialPageRoute(builder: (context) => const OutletPage()));
        } else {
          Utils().toastMessage(data['message']);
        }

      }

      else{
          Utils().toastMessage("Failed to login. Please try again");
        }

      

      setState(() {
        loading = false;
      });
    } catch (e) {
      print(e.toString());
    }
  }

   Future<String?> getPhone() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('phone');
  }
}
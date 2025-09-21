import 'dart:async';
import 'package:flutter/material.dart';
import 'package:scanner/Views/activelist_page.dart';
import 'package:scanner/Views/expiredlist_page.dart';
import 'package:scanner/Views/home_page.dart';
import 'package:scanner/Views/login_page.dart';
import 'package:scanner/Views/outlet_page.dart';
import 'package:scanner/Views/scan_qr_code_page.dart';
import 'package:scanner/Views/unpaidlist_page.dart';
import 'dart:math' as math;
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _controller =
      AnimationController(duration: const Duration(seconds: 3), vsync: this)
        ..repeat();

  bool isLoggedIn = false;

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }

  Future<bool> getSharedPrefs() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    isLoggedIn = prefs.getBool("isLoggedIn") ?? false;
    return isLoggedIn;
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getSharedPrefs();
    Timer(
        const Duration(seconds: 2),
        () => Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    isLoggedIn ? const OutletPage() : const LoginPage())));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AnimatedBuilder(
              animation: _controller,
              child: Container(
                height: 200,
                width: 200,
                child: const Center(
                  child: Image(image: AssetImage('images/logo.png')),
                ),
              ),
              builder: (BuildContext context, Widget? child) {
                return Transform.rotate(
                  angle: _controller.value * 2.0 * math.pi,
                  child: child,
                );
              }),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.08,
          ),
          const Align(
            alignment: Alignment.center,
            child: Text(
              "Zii Zii Island",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
            ),
          )
        ],
      )),
    );
  }
}

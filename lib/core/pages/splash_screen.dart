import 'dart:async';
import 'dart:convert';

import 'package:car_fix_app/core/enums/user_role.dart';
import 'package:car_fix_app/core/pages/onboarding_screen.dart';
import 'package:car_fix_app/customer_dashboard_page.dart';
import 'package:car_fix_app/features/auth/data/model/user_model.dart';
import 'package:car_fix_app/features/auth/presentation/pages/login_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../admin_dashboard_page.dart';
import '../../features/auth/domain/entity/user_info.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  String _appVersion = "0.0.0";
  @override
  void initState() {
    super.initState();
    FlutterNativeSplash.remove();
    _initAppInfo();
  }

  Future<void> _initAppInfo() async {
    final PackageInfo packageInfo = await PackageInfo.fromPlatform();

    setState(() {
      _appVersion = packageInfo.version;
    });

    final sharedPref = await SharedPreferences.getInstance();
    final String? token = sharedPref.getString('token');
    final String? me = sharedPref.getString('me');

    User? user;

    if (me != null) {
      user = UserModel.fromJson(jsonDecode(me));
    }

    final bool? firstTime = sharedPref.getBool('firstTime');

    Timer(const Duration(seconds: 2), () {
      if (token != null && user?.role != null && user?.email != null) {
        if (user?.role == UserRole.admin) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => AdminDashboardPage(user: user!),
            ),
          );
        } else {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => CustomerDashboardPage(user: user!),
            ),
          );
        }
      } else if (firstTime == null || firstTime == true) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const OnboardingScreen()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LoginPage()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFE9F0FB), Color(0xFFFFFFFF)],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 3),
              // App Logo and Branding
              _buildLogo(),
              const SizedBox(height: 24),
              const Text(
                'AutoFix',
                style: TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1A1A),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Reliable repairs, on demand',
                style: TextStyle(fontSize: 16, color: Color(0xFF748A9D)),
              ),
              const Spacer(flex: 2),
              // Progress Indicator and Version
              _buildLoadingIndicator(),
              const SizedBox(height: 16),
              Text(
                _appVersion,
                style: const TextStyle(color: Color(0xFFB0BCC7), fontSize: 12),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF3F7AF6),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF3F7AF6).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: const Icon(
        Icons.directions_car_filled_rounded, // Replace with your SVG icon
        size: 60,
        color: Colors.white,
      ),
    );
  }

  Widget _buildLoadingIndicator() {
    return SizedBox(
      width: 140,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: const LinearProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF3F7AF6)),
          backgroundColor: Color(0xFFE0E0E0),
          minHeight: 4,
        ),
      ),
    );
  }
}

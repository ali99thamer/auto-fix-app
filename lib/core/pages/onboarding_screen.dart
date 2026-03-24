import 'package:car_fix_app/core/pages/first_onboarding_page.dart';
import 'package:car_fix_app/core/pages/second_onboarding_page.dart';
import 'package:car_fix_app/core/pages/third_onboarding_page.dart';
import 'package:car_fix_app/core/widgets/CustomAnimated.dart';
import 'package:car_fix_app/features/auth/presentation/pages/login_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late SharedPreferences sharedPref;

  @override
  void initState() {
    FlutterNativeSplash.remove();
    _loadPref();
    super.initState();
  }

  Future<void> _loadPref() async {
    sharedPref = await SharedPreferences.getInstance();
  }

  final PageController _pageController = PageController();
  int index = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFF3F7FC), Color(0xFFFFFFFF)],
            ),
          ),
          child: Stack(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: PageView(
                      controller: _pageController,
                      onPageChanged: (value) => {
                        setState(() {
                          index = value;
                        }),
                      },
                      children: const [
                        FirstOnboardingPage(),
                        SecondOnboardingPage(),
                        ThirdOnboardingPage(),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Visibility(
                    visible: index != 2,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AnimatedIndicator(isActive: index == 0),
                        const SizedBox(width: 5),
                        AnimatedIndicator(isActive: index == 1),
                        const SizedBox(width: 5),
                        AnimatedIndicator(isActive: index == 2),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.only(
                      top: 10,
                      right: 50,
                      left: 50,
                      bottom: 10,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: ElevatedButton(
                      onPressed: () {
                        if (index == 2) {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LoginPage(),
                            ),
                          );

                          sharedPref.setBool('firstTime', false);
                        } else {
                          _pageController.animateToPage(
                            index + 1,
                            duration: const Duration(milliseconds: 250),
                            curve: Curves.linear,
                          );
                        }
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Text(index == 2 ? "Get Started" : "Next"),
                          Icon(Icons.arrow_forward),
                        ],
                      ),
                    ),
                  ),
                  // Visibility(
                  //   visible: index == 2,
                  //   child: Row(
                  //     crossAxisAlignment: CrossAxisAlignment.center,
                  //     mainAxisAlignment: MainAxisAlignment.center,
                  //     children: [
                  //       const Text("Already have an account?"),
                  //       TextButton(
                  //         style: ButtonStyle(
                  //           overlayColor: WidgetStateProperty.all(
                  //             Colors.transparent,
                  //           ),
                  //         ),
                  //         onPressed: () {
                  //           Navigator.pushReplacement(
                  //             context,
                  //             MaterialPageRoute(
                  //               builder: (context) => const LoginPage(),
                  //             ),
                  //           );
                  //           sharedPref.setBool('firstTime', false);
                  //         },
                  //         child: const Text("Log In"),
                  //       ),
                  //     ],
                  //   ),
                  // ),
                ],
              ),
              Visibility(
                visible: index != 2,
                child: Positioned(
                  top: 50,
                  right: 20,
                  child: InkWell(
                    onTap: () {
                      _pageController.animateToPage(
                        2,
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.linear,
                      );
                    },
                    child: const Text(
                      "Skip",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

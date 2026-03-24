import 'package:flutter/material.dart';

class TopBanner extends StatelessWidget {
  const TopBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return SizedBox(
      height: size.height * 0.4,
      width: double.infinity,
      child: Stack(
        children: [
          // Background Image with Color Overlay
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/car_workshop_bg.png'),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  Color(0x99246BFD), // Semi-transparent blue
                  BlendMode.overlay,
                ),
              ),
            ),
          ),
          // Logo in a white square
          Positioned(
            top: 30,
            left: MediaQuery.of(context).size.width / 2 - 35,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Icon(
                Icons.directions_car_filled_rounded,
                size: 40,
                color: Theme.of(context).primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

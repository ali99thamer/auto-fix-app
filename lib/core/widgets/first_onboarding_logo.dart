import 'package:flutter/material.dart';

class FirstOnboardingLogo extends StatelessWidget {
  final double width;
  final double height;
  const FirstOnboardingLogo({
    required this.height,
    required this.width,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          // Main Card
          Container(
            width: width,
            height: height,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(32),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 30,
                  offset: const Offset(0, 20),
                ),
              ],
            ),
            child: const Center(
              child: Icon(Icons.car_repair, size: 60, color: Color(0xFF2F6BFF)),
            ),
          ),

          // Left Blue Icon
          Positioned(
            left: -18,
            child: Transform.rotate(
              angle: -0.2,
              child: const _ReqSmallIcon(
                icon: Icons.verified_user,
                backgroundColor: Color(0xFF2F6BFF),
                iconColor: Colors.white,
              ),
            ),
          ),

          // Top Right Calendar Icon
          Positioned(
            top: 32,
            right: -18,
            child: Transform.rotate(
              angle: 0.2,
              child: const _ReqSmallIcon(
                icon: Icons.calendar_month,
                backgroundColor: Colors.white,
                iconColor: Colors.orange,
              ),
            ),
          ),

          // Bottom Right Tool Icon
          const Positioned(
            bottom: -18,
            right: 45,
            child: _SmallIcon(
              icon: Icons.build,
              backgroundColor: Colors.black,
              iconColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

class _SmallIcon extends StatelessWidget {
  final IconData icon;
  final Color backgroundColor;
  final Color iconColor;

  const _SmallIcon({
    required this.icon,
    required this.backgroundColor,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Icon(icon, size: 20, color: iconColor),
    );
  }
}

class _ReqSmallIcon extends StatelessWidget {
  final IconData icon;
  final Color backgroundColor;
  final Color iconColor;

  const _ReqSmallIcon({
    required this.icon,
    required this.backgroundColor,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(10),
        shape: BoxShape.rectangle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Icon(icon, size: 20, color: iconColor),
    );
  }
}

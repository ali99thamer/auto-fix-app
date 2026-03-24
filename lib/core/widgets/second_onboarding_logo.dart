import 'package:flutter/material.dart';

class SecondOnboardingLogo extends StatelessWidget {
  const SecondOnboardingLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Main Card
          Container(
            width: 320,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x14000000), // black with alpha
                  blurRadius: 30,
                  offset: Offset(0, 20),
                ),
              ],
            ),
            child: const Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _ServiceItem(
                  icon: Icons.car_repair,
                  iconBg: Color(0xFFEAF2FF),
                  iconColor: Color(0xFF2F6BFF),
                  title: 'Body Repair',
                  rating: '4.9',
                  reviews: '(128)',
                  showArrow: true,
                ),
                Divider(height: 24),
                _ServiceItem(
                  icon: Icons.oil_barrel,
                  iconBg: Color(0xFFFFF3E8),
                  iconColor: Color(0xFFFF9F43),
                  title: 'Oil Change',
                  subtitle: true,
                ),
              ],
            ),
          ),

          // Search floating icon
          const Positioned(
            left: -18,
            bottom: 24,
            child: _FloatingIcon(
              icon: Icons.search,
              background: Colors.white,
              iconColor: Color(0xFF2F6BFF),
            ),
          ),

          // Check floating icon
          Positioned(
            right: -18,
            top: -18,
            child: Transform.rotate(
              angle: 0.3,
              child: const _FloatingIcon(
                icon: Icons.check,
                background: Color(0xFF2ECC71),
                iconColor: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ServiceItem extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String? rating;
  final String? reviews;
  final bool subtitle;
  final bool showArrow;

  const _ServiceItem({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    this.rating,
    this.reviews,
    this.subtitle = false,
    this.showArrow = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Icon
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: iconBg,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: iconColor),
        ),
        const SizedBox(width: 12),

        // Text
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: subtitle ? FontWeight.w500 : FontWeight.w600,
                  color: subtitle ? Colors.grey : const Color(0xFF0F172A),
                ),
              ),
              if (rating != null) const SizedBox(height: 4),
              if (rating != null)
                Row(
                  children: [
                    const Icon(Icons.star, size: 14, color: Color(0xFFFACC15)),
                    const SizedBox(width: 4),
                    Text('$rating ', style: const TextStyle(fontSize: 13)),
                    Text(
                      reviews!,
                      style: const TextStyle(fontSize: 13, color: Colors.grey),
                    ),
                  ],
                ),
              if (subtitle)
                Container(
                  margin: const EdgeInsets.only(top: 6),
                  width: 80,
                  height: 6,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
            ],
          ),
        ),

        if (showArrow) const Icon(Icons.chevron_right, color: Colors.grey),
      ],
    );
  }
}

class _FloatingIcon extends StatelessWidget {
  final IconData icon;
  final Color background;
  final Color iconColor;

  const _FloatingIcon({
    required this.icon,
    required this.background,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: background,
        shape: BoxShape.rectangle,
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 12,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Icon(icon, color: iconColor, size: 20),
    );
  }
}

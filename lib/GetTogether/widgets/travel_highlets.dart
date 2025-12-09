import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:gotogether/utils/Helper.dart';

class TravelHighlights extends StatelessWidget {
  const TravelHighlights({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Helper.isdark(context);

    final List<_HighlightCardData> highlights = [
      _HighlightCardData(
        title: "Find Your Perfect Ride",
        description:
        "No matter where you’re going, by bus or carpool, find the perfect ride from our wide range of destinations and routes at low prices.",
        lottie: "assets/images/Globe (1).json",
        color: Colors.teal,
      ),
      _HighlightCardData(
        title: "Trust Who You Travel With",
        description:
        "We take the time to get to know each of our members and bus partners. We check reviews, profiles and IDs, so you can book with confidence.",
        lottie: "assets/images/Handshake Loop.json",
        color: Colors.green,
      ),
      _HighlightCardData(
        title: "Scroll, Click, Tap and Go!",
        description:
        "Booking a ride has never been easier! Our simple app lets you find and book a nearby ride in just minutes.",
        lottie: "assets/images/Button Press.json",
        color: Colors.orange,
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: 20),
        Text(
          "Why GoTogether?",
          style: TextStyle(
            fontFamily: "Bungee",
            fontSize: 20,
            color: isDark ? Colors.tealAccent : Colors.teal,
          ),
        ),
        const SizedBox(height: 16),
        ...highlights.map((data) => _HighlightCard(data: data, isDark: isDark)),
        const SizedBox(height: 20),
      ],
    );
  }
}

class _HighlightCardData {
  final String title;
  final String description;
  final String lottie;
  final Color color;

  _HighlightCardData({
    required this.title,
    required this.description,
    required this.lottie,
    required this.color,
  });
}

class _HighlightCard extends StatelessWidget {
  final _HighlightCardData data;
  final bool isDark;
  const _HighlightCard({required this.data, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            data.color.withOpacity(0.35),
            isDark ? Colors.black12 : Colors.white,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: data.color.withOpacity(0.15),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Lottie.asset(
              data.lottie,
              width: 90,
              height: 90,
              repeat: true,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.title,
                    style: TextStyle(
                      color: data.color,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    data.description,
                    style: TextStyle(
                      color: isDark ? Colors.white70 : Colors.black87,
                      height: 1.4,
                      fontSize: 13.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

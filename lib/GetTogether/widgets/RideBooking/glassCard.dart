import 'package:flutter/material.dart';
import 'package:get/get.dart';

class glassCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Widget> children;
  final Color color;
  const glassCard({super.key, required this.title, required this.icon, required this.children, required this.color});

  @override
  Widget build(BuildContext context) {
    return  Container(
      key: ValueKey(title),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.6),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.15),
            blurRadius: 12,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: color, size: 22),
              const SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: color,
                    overflow: TextOverflow.ellipsis
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          ...children,
        ],
      ),
    );
  }
}

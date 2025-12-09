import 'package:flutter/material.dart';
import 'package:get/get.dart';
class TripTypeSelector extends StatelessWidget {
  final Function(String) onSelect;
  const TripTypeSelector({required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Wrap(
          runSpacing: 20,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
            const SizedBox(height: 0),
            const Center(
              child: Text(
                "Choose Trip Type",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Colors.teal,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "Select what you’d like to do for this route.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade600),
            ),
            const SizedBox(height: 25),

            // Ride option
            GestureDetector(
              onTap: () => onSelect("ride"),
              child: _optionCard(
                icon: Icons.directions_car_rounded,
                title: "Book a Ride",
                color: Colors.teal,
                subtitle:
                "Travel with others heading the same way and share costs.",
              ),
            ),

            // Parcel option
            GestureDetector(
              onTap: () => onSelect("parcel"),
              child: _optionCard(
                icon: Icons.local_shipping_rounded,
                title: "Send a Parcel",
                color: Colors.green,
                subtitle:
                "Send your parcel safely with someone already traveling.",
              ),
            ),

            // Back button
            Center(
              child: TextButton.icon(
                onPressed: () => Get.back(), // Allow going back only manually
                icon: const Icon(Icons.arrow_back_ios_new_rounded,
                    color: Colors.blue),
                label: const Text(
                  "Back",
                  style: TextStyle(color: Colors.blue),
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget _optionCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
  }) {
    return Container(

      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: ListTile(
        leading: CircleAvatar(
          radius: 25,
          backgroundColor: color.withOpacity(0.2),
          child: Icon(icon, color: color, size: 28),
        ),
        title: Text(
          title,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(color: Colors.grey.shade700, fontSize: 13),
        ),
      ),
    );
  }
}

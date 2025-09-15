import 'package:get/get.dart';

// A simple data model for a transaction
class Transaction {
  final String title;
  final String date;
  final double amount;
  final String status;

  Transaction({
    required this.title,
    required this.date,
    required this.amount,
    required this.status,
  });
}

class EarningsController extends GetxController {
  // --- STATE VARIABLES ---
  final totalEarnings = 2150.75.obs;

  // Dummy list of past transactions for the history
  final List<Map<String, dynamic>> transactionHistory = [
    {"title": "Ride Completed", "amount": 250.0, "isCredit": true},
    {"title": "Service Fee", "amount": -30.0, "isCredit": false},
    {"title": "Parcel Delivery", "amount": 150.0, "isCredit": true},
    {"title": "Refund", "amount": -50.0, "isCredit": false},
  ];

  // Dummy data for the weekly bar chart (0=Mon, 6=Sun)
  final List<double> weeklyEarnings = [50.0, 120.0, 260.0, 0.0, 450.0, 80.0, 0.0];
}

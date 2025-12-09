import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotogether/GetTogether/controllers/vehicle_controller.dart';
import 'package:gotogether/GetTogether/screens/Navigator.dart';
import 'package:gotogether/GetTogether/widgets/rider/textfield.dart';
import 'package:gotogether/utils/Helper.dart';
import 'package:gotogether/GetTogether/screens/RIder/vehicle_media.dart';

class VehicleDetailsScreen extends StatelessWidget {
  final VehicleController controller = Get.put(VehicleController());

  @override
  Widget build(BuildContext context) {
    final bool isDark = Helper.isdark(context);
    final Color primaryColor = Colors.blueAccent;
    final Color secondaryColor = isDark ? Colors.white70 : Colors.black87;
    final Color cardColor = isDark ? Colors.grey.shade900 : Colors.white;
    final Color hintColor =
    isDark ? Colors.grey.shade400 : Colors.grey.shade600;

    return Scaffold(
      backgroundColor:
      isDark ? const Color(0xFF121212) : const Color(0xFFF8F8FF),

      appBar: AppBar(
        automaticallyImplyLeading: false,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(30),
            bottomRight: Radius.circular(30),
          ),
        ),
        elevation: 0,
        backgroundColor: Colors.grey.withOpacity(0.15),
        centerTitle: true,
        title: const Text(
          "Vehicle Details",
          style: TextStyle(
            color: Colors.blue,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => Get.offAll(() => ScreenNavigator()),
            icon: const Icon(Icons.cancel_outlined, color: Colors.redAccent),
            tooltip: "Cancel",
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Provide accurate details about your vehicle to help others identify it easily.",
                style: TextStyle(
                  color: hintColor,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 25),

              // Vehicle Type Dropdown
              Obx(
                    () => styledCard(
                  context,
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      hintText: "Select vehicle type",
                      hintStyle: TextStyle(color: hintColor),
                      border: InputBorder.none,
                    ),
                    dropdownColor: cardColor,
                    value: controller.type.value.isEmpty
                        ? null
                        : controller.type.value,
                    items: const [
                      DropdownMenuItem(value: "car", child: Text("Car 🚘")),
                      DropdownMenuItem(value: "bike", child: Text("Bike 🏍️")),
                      DropdownMenuItem(value: "bus", child: Text("Bus 🚌")),
                      DropdownMenuItem(value: "auto", child: Text("Auto 🚖")),
                    ],
                    onChanged: (val) => controller.type.value = val!,
                    validator: (v) =>
                    v == null ? "Please select a vehicle type" : null,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Text Fields
              styledCard(
                context,
                buildTextField(
                  label: "Make",
                  hint: "e.g. Honda",
                  controller: controller.make,
                  icon: Icons.factory_outlined,
                ),
              ),
              const SizedBox(height: 16),

              styledCard(
                context,
                buildTextField(
                  label: "Model",
                  hint: "e.g. City",
                  controller: controller.model,
                  icon: Icons.directions_car,
                ),
              ),
              const SizedBox(height: 16),

              styledCard(
                context,
                buildTextField(
                  label: "Year",
                  hint: "e.g. 2022",
                  controller: controller.year,
                  icon: Icons.calendar_today,
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(height: 16),

              styledCard(
                context,
                buildTextField(
                  label: "Registration Number",
                  hint: "e.g. TS09AB1234",
                  controller: controller.regNumber,
                  icon: Icons.confirmation_num,
                  textCapitalization: TextCapitalization.characters,
                ),
              ),
              const SizedBox(height: 16),

              styledCard(
                context,
                buildTextField(
                  label: "Seats",
                  hint: "e.g. 4",
                  controller: controller.seats,
                  icon: Icons.event_seat,
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(height: 16),

              styledCard(
                context,
                buildTextField(
                  label: "Parcel Capacity (in Kg)",
                  hint: "e.g. 50",
                  controller: controller.parcelCapacityKg,
                  icon: Icons.local_shipping,
                  keyboardType: TextInputType.number,
                ),
              ),

              const SizedBox(height: 40),

              // Continue Button
              Center(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isDark
                          ? [
                        Colors.blueGrey.shade800,
                        Colors.blueGrey.shade700
                      ]
                          : [Colors.blue, Colors.blueAccent],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: primaryColor.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ElevatedButton(
                    onPressed: controller.onContinue,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                    ),
                    child: const Text(
                      "Continue →",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // Styled card container
  Widget styledCard(BuildContext context, Widget child) {
    final bool isDark = Helper.isdark(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey.shade900 : Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          if (!isDark)
            BoxShadow(
              color: Colors.blueAccent.withOpacity(0.08),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
        ],
      ),
      child: child,
    );
  }
}

import 'package:flutter/material.dart';

class History extends StatelessWidget {
  const History({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("History"),
        automaticallyImplyLeading: false,
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          // My Trips Section
          Expanded(
            child: Container(
              color: Colors.green.withOpacity(0.05),
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.flight_takeoff, color: Colors.green),
                      SizedBox(width: 8),
                      Text(
                        'My Trips',
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Show empty or list
                  Expanded(
                    child: true
                        ? Center(
                      child: Text(
                        "No Trips Yet!!",
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium!
                            .copyWith(color: Colors.grey.withOpacity(0.6)),
                      ),
                    )
                        : ListView.builder(
                      itemCount: 10,
                      itemBuilder: (context, index) {
                        return Card(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor:
                              Colors.green.withOpacity(0.1),
                              child: const Icon(Icons.flight_takeoff,
                                  color: Colors.green),
                            ),
                            title: Text('Trip ${index + 1}'),
                            subtitle: const Text('Trip details here...'),
                            trailing: const Icon(Icons.arrow_forward_ios,
                                size: 16, color: Colors.grey),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),

          const Divider(height: 1, thickness: 1, color: Colors.grey),

          // My Rides Section
          Expanded(
            child: Container(
              color: Colors.blue.withOpacity(0.05),
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.directions_car, color: Colors.blue),
                      SizedBox(width: 8),
                      Text(
                        'My Rides',
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  Expanded(
                    child: true
                        ? Center(
                      child: Text(
                        "No Rides Yet!\nStart publishing rides to earn money!!",
                        textAlign: TextAlign.center,
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium!
                            .copyWith(color: Colors.grey.withOpacity(0.6)),
                      ),
                    )
                        : ListView.builder(
                      itemCount: 10,
                      itemBuilder: (context, index) {
                        return Card(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor:
                              Colors.blue.withOpacity(0.1),
                              child: const Icon(Icons.directions_car,
                                  color: Colors.blue),
                            ),
                            title: Text('Ride ${index + 1}'),
                            subtitle: const Text('Ride details here...'),
                            trailing: const Icon(Icons.arrow_forward_ios,
                                size: 16, color: Colors.grey),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

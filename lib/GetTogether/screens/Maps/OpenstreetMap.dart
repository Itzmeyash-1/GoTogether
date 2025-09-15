import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_location_marker/flutter_map_location_marker.dart';
import 'package:latlong2/latlong.dart';
class Openstreetmap extends StatefulWidget {
  const Openstreetmap({super.key});

  @override
  State<Openstreetmap> createState() => _OpenstreetmapState();
}

class _OpenstreetmapState extends State<Openstreetmap> {

  MapController controller=MapController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
          onPressed: (){},
          shape: CircleBorder(),
          backgroundColor: Colors.black.withOpacity(0.7),
        child: Icon(Icons.location_searching,size: 30,color: Colors.blue,),
      ),
      appBar: AppBar(
        centerTitle: false,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.location_pin,color: Colors.green,),
            Text("Select Locations in Maps",style: Theme.of(context).textTheme.titleMedium!.copyWith(color: Colors.blue),),
          ],
        ),
        backgroundColor: Colors.grey.withOpacity(0.2),
        automaticallyImplyLeading: true,

      ),
      body: Stack(
        children: [
          FlutterMap(
              mapController: controller,
              options: MapOptions(
                initialCenter: LatLng(14.4673,78.8242),
                initialZoom: 6,
                maxZoom: 100,
                minZoom: 0,

              ),
              
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                    userAgentPackageName: 'com.gotogether.app'

                ),




              ]
          )
        ],

      ),
    );
  }
}

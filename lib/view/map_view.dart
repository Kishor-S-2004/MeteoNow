import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MapView extends StatefulWidget {
  const MapView({super.key});

  @override
  State<MapView> createState() => _MapViewState();
}

class _MapViewState extends State<MapView> {
  LatLng _selectedPoint =  LatLng(20.5937, 78.9629);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    appBar: AppBar(
      title: Text('Map'),
    ),
      body: Column(
        children: [

          Expanded(
            child: FlutterMap(
                options: MapOptions(
              center: _selectedPoint,
                  zoom: 4,
                  onTap: (_, point) {
                    setState(() {
                      _selectedPoint = point;
                    });

                    debugPrint('Latitude = ${point.latitude}   Longitude = ${point.longitude}' );
                  },
            ), children: [
              TileLayer(
                urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                userAgentPackageName: "com.example.open_meteo",
              ),

              MarkerLayer(markers: [
                Marker(point: _selectedPoint,width: 40,height:40,child: Icon(Icons.location_on_rounded,color: Colors.red,size: 40,))
              ])
            ]),
          ),
        ],
      ),
    );
  }
}

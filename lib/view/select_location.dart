import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:get/get.dart';
import 'package:open_meteo/view/homescreen_view.dart';
import 'package:open_meteo/view_model/weather_viewmodel.dart';

class SelectLocation extends StatefulWidget {
  const SelectLocation({super.key});

  @override
  State<SelectLocation> createState() => _SelectLocationState();
}

class _SelectLocationState extends State<SelectLocation> {
  final WeatherViewmodel vm = Get.put(WeatherViewmodel());
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(title: Text('Select Location')),
      body: Obx(()=> FlutterMap(
          options: MapOptions(
            onTap: (tapPosition, point) {
              vm.getWeather(point);
              Get.dialog(AlertDialog(
                title: Text('Change Location'),
                content: Text('Are you sure you want to change location and fetch the weather data?'),
                actions: [TextButton(onPressed: () {
                  Get.back();
                }, child: Text('No')),
                  TextButton(onPressed: () {
                    Get.to(HomescreenView());
                    Get.snackbar('Changed Location', 'You have changed the location,and given below are the weather details',backgroundColor: isDark ? Colors.white : Colors.black,duration: Duration(seconds: 3),colorText: isDark ?  Colors.black : Colors.white);
                  }, child: Text('Yes'))],
              ),);
              // Navigator.pop(context);
            },
            zoom: 4,
            center: vm.selectedPoint.value,
          ),
          children: [
            TileLayer(
              urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
              userAgentPackageName: "com.example.open_meteo",
            ),
            MarkerLayer(markers:[ Marker(point: vm.selectedPoint.value, child: Icon(Icons.location_on,color: Colors.red,))]),

          ],
        ),
      ),
    );
  }
}

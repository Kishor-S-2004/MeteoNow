// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';
//
// import '../model/openmeteo_model.dart';
// import '../services/weather_api.dart';
//
// class MapWeatherScreen extends StatefulWidget {
//   const MapWeatherScreen({super.key});
//
//   @override
//   State<MapWeatherScreen> createState() => _MapWeatherScreenState();
// }
//
// class _MapWeatherScreenState extends State<MapWeatherScreen> {
//   LatLng _selectedLocation = const LatLng(20.5937, 78.9629);
//   OpenMeteo? _weather;
//   bool _loading = false;
//
//   final WeatherService _weatherService = WeatherService();
//
//   Future<void> _fetchWeather(LatLng point) async {
//     setState(() => _loading = true);
//
//     final data = await _weatherService.fetchWeather(
//       latitude: point.latitude,
//       longitude: point.longitude,
//     );
//
//     setState(() {
//       _selectedLocation = point;
//       _weather = data;
//       _loading = false;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Map Weather")),
//       body: Column(
//         children: [
//
//           /* ---------------- MAP ---------------- */
//           Expanded(
//             child: FlutterMap(
//               options: MapOptions(
//                 center: _selectedLocation,
//                 zoom: 4,
//                 onTap: (_, point) => _fetchWeather(point),
//               ),
//               children: [
//                 TileLayer(
//                   urlTemplate:
//                   "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
//                   userAgentPackageName: "com.example.mapweather",
//                 ),
//                 MarkerLayer(
//                   markers: [
//                     Marker(
//                       point: _selectedLocation,
//                       width: 40,
//                       height: 40,
//                       child: const Icon(
//                         Icons.location_pin,
//                         color: Colors.red,
//                         size: 40,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//
//           /* ---------------- WEATHER ---------------- */
//           Container(
//             height: 300,
//             width: double.infinity,
//             padding: const EdgeInsets.all(16),
//             color: Colors.blue.shade50,
//             child: _loading
//                 ? const Center(child: CircularProgressIndicator())
//                 : _weather == null
//                 ? const Center(child: Text("Tap on the map"))
//                 : Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//
//                 /* CURRENT WEATHER */
//                 Text(
//                   "📍 ${_weather!.timezone}",
//                   style: const TextStyle(
//                       fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//                 const SizedBox(height: 8),
//                 Text(
//                   "🌡 ${_weather!.current.temperature2M} "
//                       "${_weather!.currentUnits.temperature2M}",
//                   style: const TextStyle(fontSize: 20),
//                 ),
//                 Text(
//                   "💨 ${_weather!.current.windSpeed10M} "
//                       "${_weather!.currentUnits.windSpeed10M}",
//                 ),
//
//                 const SizedBox(height: 16),
//
//                 /* UPCOMING HOURS */
//                 const Text(
//                   "Upcoming hours",
//                   style: TextStyle(
//                       fontSize: 16, fontWeight: FontWeight.bold),
//                 ),
//                 const SizedBox(height: 8),
//
//                 SizedBox(
//                   height: 100,
//                   child: ListView.builder(
//                     scrollDirection: Axis.horizontal,
//                     itemCount: 12, // next 12 hours
//                     itemBuilder: (context, index) {
//                       return Container(
//                         width: 120,
//                         margin: const EdgeInsets.only(right: 8),
//                         padding: const EdgeInsets.all(8),
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                         child: Column(
//                           mainAxisAlignment:
//                           MainAxisAlignment.center,
//                           children: [
//                             Text(
//                               _weather!.hourly.time[index]
//                                   .substring(11),
//                               style: const TextStyle(fontSize: 12),
//                             ),
//                             const SizedBox(height: 6),
//                             Text(
//                               "${_weather!.hourly.temperature2M[index]} "
//                                   "${_weather!.hourlyUnits.temperature2M}",
//                             ),
//                             Text(
//                               "💨 ${_weather!.hourly.windSpeed10M[index]}",
//                             ),
//                           ],
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import 'package:open_meteo/view/select_location.dart';
import 'package:open_meteo/view/widgets/homescreen_widgets.dart';
import 'package:open_meteo/view_model/weather_viewmodel.dart';

class HomescreenView extends StatelessWidget {
  HomescreenView({super.key});

  final WeatherViewmodel vm = Get.put(WeatherViewmodel());

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              text: 'Good Morning',
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
            CustomText(
              text: 'Thu, 31 Oct',
              fontSize: 13,
              fontWeight: FontWeight.w800,
            ),
          ],
        ),
        actions: [
          Obx(
            () => IconButton(
              onPressed: () => vm.changeTheme(),
              icon: vm.isChanged.value
                  ? Icon(Icons.dark_mode)
                  : Icon(Icons.light_mode),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => SelectLocation()),
          );
        },
        child: Icon(
          Icons.location_searching,
          color: isDark ? Colors.white : Colors.black,
        ),
        backgroundColor: isDark ? Colors.black : Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Obx(() {
          if (vm.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          if (vm.weather.value == null) {
            return Center(
              child: ElevatedButton(
                onPressed: () {
                  vm.getWeather(const LatLng(17.3850, 78.4867));
                },
                child: const Text('Load Weather'),
              ),
            );
          }

          final meteo = vm.weather.value!;

          return Center(
            child: Container(
              width: double.infinity,
              height: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('asset/Group Sun.png'),
                  alignment: Alignment(1, -1),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CustomText(
                    text: '${meteo.timezone}',
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                  CustomText(
                    text: '${meteo.current.temperature2M}°',
                    fontSize: 95,
                    fontWeight: FontWeight.bold,
                  ),
                  CustomText(
                    text: 'Mostly sunny',
                    fontSize: 17,
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(height: 30),
                  Container(
                    width: 400,
                    height: 100,
                    decoration: BoxDecoration(
                      color: isDark ? Colors.white : Colors.black,

                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        CustomContainer(
                          current: 'Wind Speed',
                          currentUnit:
                              '${meteo.current.windSpeed10M} ${meteo.currentUnits.windSpeed10M}',
                        ),
                        // SizedBox(width: 40,),
                        CustomContainer(
                          current: 'Humidity',
                          currentUnit:
                              '${meteo.hourly.relativeHumidity2M.first}${meteo.hourlyUnits.relativeHumidity2M}',
                        ),
                        CustomContainer(
                          current: 'Elevation',
                          currentUnit: '${meteo.elevation}',
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 30),
                  CustomText(
                    text: 'UpComing Hours',
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),

                  SizedBox(height: 20),

                  UpComingWeather(
                    tempData: meteo.hourly.temperature2M,
                    tempUnit: meteo.hourlyUnits.temperature2M,
                    times: meteo.hourly.time,
                    relativeHumidity: meteo.hourly.relativeHumidity2M,
                    humidityUnit: meteo.hourlyUnits.relativeHumidity2M,
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import '../model/openmeteo_model.dart';
import '../services/weather_api.dart';

class WeatherViewmodel extends GetxController {
  final WeatherApi _weatherApi = WeatherApi();

  RxBool isLoading = false.obs;
  Rx<OpenMeteo?> weather = Rx<OpenMeteo?>(null);
  var selectedPoint = const LatLng(20.5937, 78.9629).obs;

  RxBool isChanged = false.obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    getWeather(selectedPoint.value);
  }

  Future<void> getWeather(LatLng point) async {
    isLoading.value = true;

    try {
      final data = await _weatherApi.fetchWeather(
        latitude: point.latitude,
        longitude: point.longitude,
      );

      selectedPoint.value = point;
      weather.value = data;
    } finally {
      isLoading.value = false;
    }
  }

  void changeTheme(){
    isChanged.value = !isChanged.value;

    Get.changeThemeMode(isChanged.value ? ThemeMode.dark : ThemeMode.light);
  }
}

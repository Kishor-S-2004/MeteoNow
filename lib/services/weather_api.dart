import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:open_meteo/model/openmeteo_model.dart';

class WeatherApi {
  static const String baseUrl ='https://api.open-meteo.com/v1/forecast';

  Future<OpenMeteo>fetchWeather({required double latitude,required double longitude})async{

    final url = Uri.parse(
        '$baseUrl'
            '?latitude=$latitude'
            '&longitude=$longitude'
            '&current=temperature_2m,wind_speed_10m'
            '&hourly=temperature_2m,relative_humidity_2m,wind_speed_10m'
            '&timezone=auto'
    );

    final response = await http.get(url);

    if(response.statusCode == 200){
      final json = jsonDecode(response.body);
      return OpenMeteo.fromJson(json);
    }else{
      throw Exception('Error');
    }
  }
}
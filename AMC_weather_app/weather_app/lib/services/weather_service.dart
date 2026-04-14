import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather.dart'; // Corrected import path
import 'package:flutter/foundation.dart';

class WeatherService {
  // IMPORTANT: Do not hardcode API keys in production apps. Use environment variables.
  static const apiKey = '355037ea1c7d2aef9cd9401d09a36a19';
  static const baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  static Future<Weather> getWeather(String cityName) async {
    String fullUrl = '$baseUrl?q=$cityName&appid=$apiKey&units=metric';

    if (kIsWeb) {
      fullUrl = 'https://corsproxy.io/?' + Uri.encodeComponent(fullUrl);
    }

    try {
      final http.Response response = await http.get(Uri.parse(fullUrl));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return Weather.fromJson(data);
      } else if (response.statusCode == 404) {
        throw Exception('City not found. Please check the spelling.');
      } else {
        throw Exception('Failed to load weather data. Status code: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to connect to the weather service.');
    }
  }
}
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_data.dart';
import '../constants/app_constants.dart';

class WeatherService {
  /// Fetch weather data by city name
  Future<WeatherData> fetchWeatherByCity(String city) async {
    final weatherUrl = '${AppConstants.weatherApiBaseUrl}${AppConstants.weatherEndpoint}?q=$city&appid=${AppConstants.weatherApiKey}&units=metric';
    
    final response = await http.get(Uri.parse(weatherUrl)).timeout(AppConstants.apiTimeout);
    
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      
      // Fetch forecast
      final forecast = await _fetchForecast(city: city);
      
      return WeatherData.fromJson(data, forecast);
    } else if (response.statusCode == 401) {
      throw Exception('Invalid API key. Please check your OpenWeatherMap API key.\n\nAPI Response: ${response.body}');
    } else if (response.statusCode == 404) {
      throw Exception('Location not found. Please check the city name.\n\nTried: $city');
    } else {
      throw Exception('Weather API error (${response.statusCode}):\n${response.body}');
    }
  }
  
  /// Fetch weather data by coordinates
  Future<WeatherData> fetchWeatherByCoordinates(double lat, double lon) async {
    final weatherUrl = '${AppConstants.weatherApiBaseUrl}${AppConstants.weatherEndpoint}?lat=$lat&lon=$lon&appid=${AppConstants.weatherApiKey}&units=metric';
    
    final response = await http.get(Uri.parse(weatherUrl)).timeout(AppConstants.apiTimeout);
    
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      
      // Fetch forecast
      final forecast = await _fetchForecast(lat: lat, lon: lon);
      
      return WeatherData.fromJson(data, forecast);
    } else if (response.statusCode == 401) {
      throw Exception('Invalid API key. Please check your OpenWeatherMap API key.\n\nAPI Response: ${response.body}');
    } else if (response.statusCode == 404) {
      throw Exception('Location not found for coordinates: $lat, $lon');
    } else {
      throw Exception('Weather API error (${response.statusCode}):\n${response.body}');
    }
  }
  
  /// Fetch 5-day forecast
  Future<List<ForecastData>> _fetchForecast({String? city, double? lat, double? lon}) async {
    String forecastUrl;
    
    if (lat != null && lon != null) {
      forecastUrl = '${AppConstants.weatherApiBaseUrl}${AppConstants.forecastEndpoint}?lat=$lat&lon=$lon&appid=${AppConstants.weatherApiKey}&units=metric';
    } else if (city != null) {
      forecastUrl = '${AppConstants.weatherApiBaseUrl}${AppConstants.forecastEndpoint}?q=$city&appid=${AppConstants.weatherApiKey}&units=metric';
    } else {
      return [];
    }
    
    try {
      final response = await http.get(Uri.parse(forecastUrl)).timeout(AppConstants.apiTimeout);
      
      if (response.statusCode == 200) {
        final forecastData = json.decode(response.body);
        final List forecastList = forecastData['list'];
        
        List<ForecastData> forecast = [];
        
        // Get one forecast per day (at 12:00 PM)
        for (var item in forecastList) {
          final dateTime = DateTime.parse(item['dt_txt']);
          if (dateTime.hour == 12) {
            forecast.add(ForecastData.fromJson(item));
            if (forecast.length >= AppConstants.maxForecastDays) break;
          }
        }
        
        return forecast;
      }
    } catch (e) {
      print('Error fetching forecast: $e');
    }
    
    return [];
  }
}

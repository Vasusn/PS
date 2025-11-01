class WeatherData {
  final String cityName;
  final double temperature;
  final double feelsLike;
  final double tempMin;
  final double tempMax;
  final String description;
  final String weatherCondition;
  final int humidity;
  final double windSpeed;
  final int pressure;
  final int visibility;
  final String sunrise;
  final String sunset;
  final List<ForecastData> forecast;

  WeatherData({
    required this.cityName,
    required this.temperature,
    required this.feelsLike,
    required this.tempMin,
    required this.tempMax,
    required this.description,
    required this.weatherCondition,
    required this.humidity,
    required this.windSpeed,
    required this.pressure,
    required this.visibility,
    required this.sunrise,
    required this.sunset,
    required this.forecast,
  });

  factory WeatherData.fromJson(Map<String, dynamic> json, List<ForecastData> forecast) {
    final main = json['main'];
    final weather = json['weather'][0];
    final wind = json['wind'];
    final sys = json['sys'];
    
    // Convert unix timestamp to time
    final sunriseTime = DateTime.fromMillisecondsSinceEpoch(sys['sunrise'] * 1000);
    final sunsetTime = DateTime.fromMillisecondsSinceEpoch(sys['sunset'] * 1000);
    
    return WeatherData(
      cityName: json['name'],
      temperature: main['temp'].toDouble(),
      feelsLike: main['feels_like'].toDouble(),
      tempMin: main['temp_min'].toDouble(),
      tempMax: main['temp_max'].toDouble(),
      description: weather['description'],
      weatherCondition: weather['main'],
      humidity: main['humidity'],
      windSpeed: wind['speed'].toDouble(),
      pressure: main['pressure'],
      visibility: json['visibility'] ?? 10000,
      sunrise: '${sunriseTime.hour.toString().padLeft(2, '0')}:${sunriseTime.minute.toString().padLeft(2, '0')}',
      sunset: '${sunsetTime.hour.toString().padLeft(2, '0')}:${sunsetTime.minute.toString().padLeft(2, '0')}',
      forecast: forecast,
    );
  }
}

class ForecastData {
  final String day;
  final double temp;
  final String condition;

  ForecastData({
    required this.day,
    required this.temp,
    required this.condition,
  });

  factory ForecastData.fromJson(Map<String, dynamic> json) {
    final dateTime = DateTime.parse(json['dt_txt']);
    final weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    
    return ForecastData(
      day: weekdays[dateTime.weekday - 1],
      temp: json['main']['temp'].toDouble(),
      condition: json['weather'][0]['main'],
    );
  }
}

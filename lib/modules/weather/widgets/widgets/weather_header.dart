import 'package:flutter/material.dart';
import '../../../../models/weather_data.dart';
import '../../../../utils/weather_utils.dart';
import '../../../../constants/app_text_styles.dart';

class WeatherHeader extends StatelessWidget {
  final WeatherData weather;
  final String locationSource;
  final Animation<double> gradientAnimation;

  const WeatherHeader({
    super.key,
    required this.weather,
    required this.locationSource,
    required this.gradientAnimation,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: gradientAnimation,
      builder: (context, child) {
        return Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                WeatherUtils.getGradientColors(weather.weatherCondition)[0],
                WeatherUtils.getGradientColors(weather.weatherCondition)[1],
                Color.lerp(
                  WeatherUtils.getGradientColors(weather.weatherCondition)[0],
                  WeatherUtils.getGradientColors(weather.weatherCondition)[1],
                  gradientAnimation.value,
                )!,
              ],
              stops: const [0.0, 0.5, 1.0],
            ),
            boxShadow: [
              BoxShadow(
                color: WeatherUtils.getGradientColors(weather.weatherCondition)[1]
                    .withOpacity(0.3),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 30),
              child: Column(
                children: [
                  _buildLocationInfo(),
                  const SizedBox(height: 30),
                  _buildWeatherIcon(),
                  const SizedBox(height: 24),
                  _buildTemperature(),
                  const SizedBox(height: 8),
                  _buildDescription(),
                  const SizedBox(height: 12),
                  _buildFeelsLike(),
                  const SizedBox(height: 30),
                  _buildMinMaxTemperature(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildLocationInfo() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withOpacity(0.3), width: 1.5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.location_on, color: Colors.white, size: 18),
          const SizedBox(width: 8),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  weather.cityName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  locationSource,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 11,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeatherIcon() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withOpacity(0.15),
        boxShadow: [
          BoxShadow(
            color: Colors.white.withOpacity(0.2),
            blurRadius: 30,
            spreadRadius: 10,
          ),
        ],
      ),
      child: Icon(
        WeatherUtils.getWeatherIcon(weather.weatherCondition),
        size: 100,
        color: Colors.white,
      ),
    );
  }

  Widget _buildTemperature() {
    return Text(
      '${weather.temperature.round()}°',
      style: AppTextStyles.temperature.copyWith(color: Colors.white),
    );
  }

  Widget _buildDescription() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        weather.description.toUpperCase(),
        style: AppTextStyles.labelUppercase.copyWith(color: Colors.white),
      ),
    );
  }

  Widget _buildFeelsLike() {
    return Text(
      'Feels like ${weather.feelsLike.round()}°',
      style: const TextStyle(
        color: Colors.white70,
        fontSize: 16,
      ),
    );
  }

  Widget _buildMinMaxTemperature() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildMinMaxTemp(
            Icons.arrow_downward,
            '${weather.tempMin.round()}°',
            'Min',
          ),
          Container(
            width: 1,
            height: 40,
            margin: const EdgeInsets.symmetric(horizontal: 30),
            color: Colors.white.withOpacity(0.3),
          ),
          _buildMinMaxTemp(
            Icons.arrow_upward,
            '${weather.tempMax.round()}°',
            'Max',
          ),
        ],
      ),
    );
  }

  Widget _buildMinMaxTemp(IconData icon, String temp, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 20),
        const SizedBox(height: 4),
        Text(
          temp,
          style: AppTextStyles.temperatureMedium.copyWith(color: Colors.white),
        ),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}

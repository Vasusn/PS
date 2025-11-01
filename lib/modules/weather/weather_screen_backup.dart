import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:http/http.dart' as http;
import 'package:permission_handler/permission_handler.dart';
import '../../l10n/app_localizations.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen>
    with SingleTickerProviderStateMixin {
  bool _isLoading = false;
  String? _error;
  WeatherData? _weatherData;
  String _locationSource = '';
  late AnimationController _gradientController;
  late Animation<double> _gradientAnimation;

  @override
  void initState() {
    super.initState();
    // Initialize gradient animation controller
    _gradientController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _gradientAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _gradientController, curve: Curves.easeInOut),
    );

    // Don't automatically fetch weather on init
    // Let user choose the method
  }

  @override
  void dispose() {
    _gradientController.dispose();
    super.dispose();
  }

  Future<void> _requestLocationPermission() async {
    final status = await Permission.location.request();

    if (status.isGranted) {
      _fetchWeatherFromCurrentLocation();
    } else if (status.isPermanentlyDenied) {
      _showPermissionPermanentlyDeniedDialog();
    }
  }

  void _showPermissionDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Location Permission Required'),
        content: const Text(
          'This app needs location permission to show weather information for your current location. '
          'You can also view weather by reading location from the text file.',
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _showSearchLocationDialog();
            },
            child: const Text('Search Location'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _requestLocationPermission();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4CAF50),
              foregroundColor: Colors.white,
            ),
            child: const Text('Grant Permission'),
          ),
        ],
      ),
    );
  }

  void _showPermissionPermanentlyDeniedDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Location Permission Denied'),
        content: const Text(
          'Location permission is permanently denied. Please enable it in app settings to use current location. '
          'You can still view weather using the file location.',
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _showSearchLocationDialog();
            },
            child: const Text('Search Location'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              openAppSettings();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4CAF50),
              foregroundColor: Colors.white,
            ),
            child: const Text('Open Settings'),
          ),
        ],
      ),
    );
  }

  Future<void> _fetchWeatherFromCurrentLocation() async {
    // Check permission first
    final status = await Permission.location.status;
    
    if (status.isDenied) {
      _showPermissionDialog();
      return;
    } else if (status.isPermanentlyDenied) {
      _showPermissionPermanentlyDeniedDialog();
      return;
    }
    
    setState(() {
      _isLoading = true;
      _error = null;
      _locationSource = 'Current Location (GPS)';
    });

    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw Exception('Location services are disabled. Please enable them in device settings.');
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      String cityName = placemarks.first.locality ?? 'Unknown';

      await _fetchWeatherData(
        cityName,
        lat: position.latitude,
        lon: position.longitude,
      );
    } catch (e) {
      print('Error in _fetchWeatherFromCurrentLocation: $e'); // Debug log
      setState(() {
        _error = 'Location Error: ${e.toString()}\n\nTry using "File Location" instead.';
        _isLoading = false;
      });
    }
  }

  Future<void> _showSearchLocationDialog() async {
    final TextEditingController searchController = TextEditingController();
    final l10n = AppLocalizations.of(context)!;
    
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.searchLocation),
        content: TextField(
          controller: searchController,
          decoration: InputDecoration(
            hintText: l10n.enterCityName,
            prefixIcon: const Icon(Icons.search, color: Color(0xFF4CAF50)),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFF4CAF50)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFF4CAF50), width: 2),
            ),
          ),
          autofocus: true,
          textCapitalization: TextCapitalization.words,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              l10n.cancel,
              style: const TextStyle(color: Colors.grey),
            ),
          ),
          ElevatedButton.icon(
            onPressed: () {
              final location = searchController.text.trim();
              if (location.isNotEmpty) {
                Navigator.pop(context);
                _fetchWeatherFromSearch(location);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(l10n.pleaseEnterLocation),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
            icon: const Icon(Icons.search),
            label: Text(l10n.search),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4CAF50),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _fetchWeatherFromSearch(String location) async {
    setState(() {
      _isLoading = true;
      _error = null;
      _locationSource = 'Searched: $location';
    });

    try {
      await _fetchWeatherData(location);
    } catch (e) {
      print('Error in _fetchWeatherFromSearch: $e'); // Debug log
      setState(() {
        _error = 'Failed to fetch weather for "$location":\n${e.toString()}';
        _isLoading = false;
      });
    }
  }

  Future<void> _fetchWeatherData(String location, {double? lat, double? lon}) async {
    try {
      // ⚠️ IMPORTANT: THIS API KEY IS INVALID! 
      // You MUST get your own FREE API key to make weather work:
      // 1. Sign up at: https://home.openweathermap.org/users/sign_up
      // 2. Get your key from: https://home.openweathermap.org/api_keys
      // 3. Replace the key below with your new key
      // 4. Wait 10-20 minutes for the key to activate
      // 5. See HOW_TO_FIX_WEATHER.md for detailed instructions
      
      const String apiKey = '379803100d4eb2e944f3d29d27b144aa'; // Replace with your key from OpenWeatherMap
      
      String url;
      if (lat != null && lon != null) {
        url = 'https://api.openweathermap.org/data/2.5/weather?lat=$lat&lon=$lon&appid=$apiKey&units=metric';
      } else {
        url = 'https://api.openweathermap.org/data/2.5/weather?q=$location&appid=$apiKey&units=metric';
      }

      print('Fetching weather from: $url'); // Debug log
      
      final response = await http.get(Uri.parse(url));
      
      print('Weather API Response: ${response.statusCode}'); // Debug log
      print('Response body: ${response.body}'); // Debug log

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        
        // Fetch 5-day forecast
        String forecastUrl;
        if (lat != null && lon != null) {
          forecastUrl = 'https://api.openweathermap.org/data/2.5/forecast?lat=$lat&lon=$lon&appid=$apiKey&units=metric';
        } else {
          forecastUrl = 'https://api.openweathermap.org/data/2.5/forecast?q=$location&appid=$apiKey&units=metric';
        }
        
        print('Fetching forecast from: $forecastUrl'); // Debug log
        
        final forecastResponse = await http.get(Uri.parse(forecastUrl));
        print('Forecast API Response: ${forecastResponse.statusCode}'); // Debug log
        
        List<ForecastData> forecast = [];
        
        if (forecastResponse.statusCode == 200) {
          final forecastData = json.decode(forecastResponse.body);
          final List forecastList = forecastData['list'];
          
          // Get one forecast per day (at 12:00 PM)
          for (var item in forecastList) {
            final dateTime = DateTime.parse(item['dt_txt']);
            if (dateTime.hour == 12) {
              forecast.add(ForecastData.fromJson(item));
              if (forecast.length >= 5) break;
            }
          }
          print('Forecast items loaded: ${forecast.length}'); // Debug log
        } else {
          print('Forecast error: ${forecastResponse.body}'); // Debug log
        }

        setState(() {
          _weatherData = WeatherData.fromJson(data, forecast);
          _isLoading = false;
        });
        print('Weather data loaded successfully!'); // Debug log
      } else if (response.statusCode == 401) {
        throw Exception('Invalid API key. Please check your OpenWeatherMap API key.\n\nAPI Response: ${response.body}');
      } else if (response.statusCode == 404) {
        throw Exception('Location not found. Please check the city name.\n\nTried: $location');
      } else {
        throw Exception('Weather API error (${response.statusCode}):\n${response.body}');
      }
    } catch (e) {
      print('Error in _fetchWeatherData: $e'); // Debug log
      setState(() {
        if (e.toString().contains('SocketException') || e.toString().contains('ClientException')) {
          _error = 'Network Error!\n\nPlease check:\n1. Internet connection is active\n2. WiFi or mobile data is enabled\n3. Try again in a moment\n\nDetails: ${e.toString()}';
        } else if (e.toString().contains('Invalid API key')) {
          _error = e.toString();
        } else if (e.toString().contains('Location not found')) {
          _error = e.toString();
        } else {
          _error = 'Error: ${e.toString()}\n\nPlease check:\n1. Internet connection\n2. Location spelling\n3. API key is valid';
        }
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () async {
          if (_weatherData != null && _locationSource.isNotEmpty) {
            // Re-fetch the last location
            if (_locationSource.contains('Searched:')) {
              final location = _locationSource.split('Searched:')[1].trim();
              await _fetchWeatherFromSearch(location);
            } else {
              await _fetchWeatherFromCurrentLocation();
            }
          }
        },
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : _error != null
                ? _buildErrorView()
                : _weatherData != null
                    ? _buildWeatherView()
                    : _buildInitialView(),
      ),
    );
  }

  Widget _buildInitialView() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF4CAF50),
            Color(0xFF2E7D32),
          ],
        ),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(30),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.white.withOpacity(0.3),
                      blurRadius: 30,
                      spreadRadius: 10,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.wb_sunny_outlined,
                  size: 80,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 32),
              const Text(
                'Weather Information',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                'Get real-time weather updates for your location or any city',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white.withOpacity(0.9),
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 48),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: ElevatedButton.icon(
                  onPressed: _fetchWeatherFromCurrentLocation,
                  icon: const Icon(Icons.my_location, size: 24),
                  label: const Text(
                    'Use Current Location',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF4CAF50),
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    elevation: 0,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              OutlinedButton.icon(
                onPressed: _showSearchLocationDialog,
                icon: const Icon(Icons.search, size: 24),
                label: Text(
                  AppLocalizations.of(context)!.findLocation,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
                  side: const BorderSide(color: Colors.white, width: 2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildErrorView() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF4CAF50),
            Color(0xFF2E7D32),
          ],
        ),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(30),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.error_outline,
                  size: 80,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Oops! Something went wrong',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  _error!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.white,
                    height: 1.5,
                  ),
                ),
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: _showSearchLocationDialog,
                icon: const Icon(Icons.search, size: 24),
                label: const Text(
                  'Search Location',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF4CAF50),
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  elevation: 8,
                  shadowColor: Colors.black.withOpacity(0.3),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWeatherView() {
    final weather = _weatherData!;
    
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Column(
        children: [
          // Animated Header with gradient
          AnimatedBuilder(
            animation: _gradientAnimation,
            builder: (context, child) {
              return Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      _getGradientColors(weather.weatherCondition)[0],
                      _getGradientColors(weather.weatherCondition)[1],
                      Color.lerp(
                        _getGradientColors(weather.weatherCondition)[0],
                        _getGradientColors(weather.weatherCondition)[1],
                        _gradientAnimation.value,
                      )!,
                    ],
                    stops: [0.0, 0.5, 1.0],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: _getGradientColors(weather.weatherCondition)[1].withOpacity(0.3),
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
                        // Location info with icon
                        Container(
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
                                      _locationSource,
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
                        ),
                        const SizedBox(height: 30),
                        
                        // Weather icon with glow effect
                        Container(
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
                            _getWeatherIcon(weather.weatherCondition),
                            size: 100,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 24),
                        
                        // Temperature
                        Text(
                          '${weather.temperature.round()}°',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 80,
                            fontWeight: FontWeight.w200,
                            height: 1,
                            letterSpacing: -2,
                          ),
                        ),
                        const SizedBox(height: 8),
                        
                        // Weather description
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            weather.description.toUpperCase(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 2,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        
                        Text(
                          'Feels like ${weather.feelsLike.round()}°',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 30),
                        
                        // Min/Max temperature in a card
                        Container(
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
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
          
          // Weather details section
          Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Section title
                  Row(
                    children: [
                      Container(
                        width: 4,
                        height: 24,
                        decoration: BoxDecoration(
                          color: const Color(0xFF4CAF50),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'Weather Details',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2E7D32),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  
                  // Weather info grid with improved cards
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.5,
                    children: [
                      _buildWeatherInfoCard(
                        Icons.air,
                        'Wind Speed',
                        '${weather.windSpeed} m/s',
                        const Color(0xFF2196F3),
                      ),
                      _buildWeatherInfoCard(
                        Icons.water_drop,
                        'Humidity',
                        '${weather.humidity}%',
                        const Color(0xFF00BCD4),
                      ),
                      _buildWeatherInfoCard(
                        Icons.compress,
                        'Pressure',
                        '${weather.pressure} hPa',
                        const Color(0xFFFF9800),
                      ),
                      _buildWeatherInfoCard(
                        Icons.visibility,
                        'Visibility',
                        '${(weather.visibility / 1000).toStringAsFixed(1)} km',
                        const Color(0xFF9C27B0),
                      ),
                      _buildWeatherInfoCard(
                        Icons.wb_sunny,
                        'Sunrise',
                        weather.sunrise,
                        const Color(0xFFFFB300),
                      ),
                      _buildWeatherInfoCard(
                        Icons.nights_stay,
                        'Sunset',
                        weather.sunset,
                        const Color(0xFF5C6BC0),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 30),
                  
                  // 5-day forecast
                  if (weather.forecast.isNotEmpty) ...[
                    Row(
                      children: [
                        Container(
                          width: 4,
                          height: 24,
                          decoration: BoxDecoration(
                            color: const Color(0xFF4CAF50),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          '5-Day Forecast',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF2E7D32),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      height: 160,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: weather.forecast.length,
                        itemBuilder: (context, index) {
                          final forecast = weather.forecast[index];
                          return _buildForecastCard(forecast, index);
                        },
                      ),
                    ),
                  ],
                  
                  const SizedBox(height: 30),
                  
                  // Action buttons with improved design
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _fetchWeatherFromCurrentLocation,
                          icon: const Icon(Icons.my_location, size: 20),
                          label: const Text('Current Location'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF4CAF50),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 4,
                            shadowColor: const Color(0xFF4CAF50).withOpacity(0.5),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _showSearchLocationDialog,
                          icon: const Icon(Icons.search, size: 20),
                          label: const Text('Find Location'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: const Color(0xFF4CAF50),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            side: const BorderSide(
                              color: Color(0xFF4CAF50),
                              width: 2,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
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
          style: const TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.w600,
          ),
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

  Widget _buildWeatherInfoCard(
    IconData icon,
    String label,
    String value,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.15),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 9.5,
              color: Colors.grey.shade600,
              fontWeight: FontWeight.w500,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade800,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildForecastCard(ForecastData forecast, int index) {
    return Container(
      width: 120,
      margin: EdgeInsets.only(
        left: index == 0 ? 0 : 8,
        right: 8,
      ),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF4CAF50),
            Color(0xFF2E7D32),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF4CAF50).withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            forecast.day,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(
              _getWeatherIcon(forecast.condition),
              color: Colors.white,
              size: 32,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${forecast.temp.round()}°C',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            forecast.condition,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 11,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  List<Color> _getGradientColors(String condition) {
    condition = condition.toLowerCase();
    if (condition.contains('clear')) {
      return [const Color(0xFF4CAF50), const Color(0xFF81C784)]; // Green theme for clear
    } else if (condition.contains('cloud')) {
      return [const Color(0xFF66BB6A), const Color(0xFF81C784)]; // Light green for clouds
    } else if (condition.contains('rain') || condition.contains('drizzle')) {
      return [const Color(0xFF2E7D32), const Color(0xFF388E3C)]; // Dark green for rain
    } else if (condition.contains('thunder')) {
      return [const Color(0xFF1B5E20), const Color(0xFF2E7D32)]; // Deep green for thunder
    } else if (condition.contains('snow')) {
      return [const Color(0xFF81C784), const Color(0xFFA5D6A7)]; // Pale green for snow
    } else if (condition.contains('mist') || condition.contains('fog')) {
      return [const Color(0xFF66BB6A), const Color(0xFF81C784)]; // Medium green for mist
    } else {
      return [const Color(0xFF4CAF50), const Color(0xFF2E7D32)]; // Default green theme
    }
  }

  IconData _getWeatherIcon(String condition) {
    condition = condition.toLowerCase();
    if (condition.contains('clear')) {
      return Icons.wb_sunny;
    } else if (condition.contains('cloud')) {
      return Icons.cloud;
    } else if (condition.contains('rain')) {
      return Icons.thunderstorm;
    } else if (condition.contains('drizzle')) {
      return Icons.grain;
    } else if (condition.contains('thunder')) {
      return Icons.flash_on;
    } else if (condition.contains('snow')) {
      return Icons.ac_unit;
    } else if (condition.contains('mist') || condition.contains('fog')) {
      return Icons.cloud_queue;
    } else {
      return Icons.wb_cloudy;
    }
  }
}

// Weather Data Model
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

// Forecast Data Model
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

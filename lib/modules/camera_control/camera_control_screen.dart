import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:async';
import '../../widgets/joystick/custom_joystick.dart';

class CameraControlScreen extends StatefulWidget {
  const CameraControlScreen({super.key});

  @override
  State<CameraControlScreen> createState() => _CameraControlScreenState();
}

class _CameraControlScreenState extends State<CameraControlScreen> {
  final TextEditingController _ipController = TextEditingController();
  String _videoStreamUrl = '';
  bool _isConnected = false;
  double _speed = 0.5; // Default speed (0.0 to 1.0)
  String _speedLevel = 'Medium';
  Timer? _connectionCheckTimer;
  bool _isCheckingConnection = false;
  String _lastDirection = '';
  Timer? _commandDebounceTimer;

  @override
  void initState() {
    super.initState();
    _loadSavedIP();
  }

  @override
  void dispose() {
    _ipController.dispose();
    _connectionCheckTimer?.cancel();
    _commandDebounceTimer?.cancel();
    super.dispose();
  }

  Future<void> _loadSavedIP() async {
    final prefs = await SharedPreferences.getInstance();
    final savedIP = prefs.getString('camera_ip');
    if (savedIP != null && savedIP.isNotEmpty) {
      setState(() {
        _ipController.text = savedIP;
      });
    }
  }

  Future<void> _saveIP() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('camera_ip', _ipController.text);
  }

  Future<void> _connectToCamera() async {
    if (_ipController.text.isEmpty) {
      _showSnackBar('Please enter a valid IP address', isError: true);
      return;
    }

    setState(() {
      _isCheckingConnection = true;
    });

    await _saveIP();

    // Construct video stream URL
    final ip = _ipController.text.trim();
    
    // Try common video stream endpoints
    final possibleUrls = [
      'http://$ip:81/stream',
      'http://$ip/video',
      'http://$ip/stream',
      'http://$ip/mjpeg',
    ];

    bool connected = false;
    for (final url in possibleUrls) {
      try {
        final response = await http.get(Uri.parse(url)).timeout(
          const Duration(seconds: 3),
        );
        if (response.statusCode == 200) {
          setState(() {
            _videoStreamUrl = url;
            _isConnected = true;
            connected = true;
          });
          _showSnackBar('Connected successfully!');
          _startConnectionCheck();
          break;
        }
      } catch (e) {
        // Try next URL
      }
    }

    if (!connected) {
      // Even if stream check fails, allow connection for control
      setState(() {
        _videoStreamUrl = possibleUrls[0];
        _isConnected = true;
      });
      _showSnackBar('Connection established. If video doesn\'t load, check camera settings.');
      _startConnectionCheck();
    }

    setState(() {
      _isCheckingConnection = false;
    });
  }

  void _startConnectionCheck() {
    _connectionCheckTimer?.cancel();
    _connectionCheckTimer = Timer.periodic(const Duration(seconds: 10), (timer) async {
      if (!_isConnected) {
        timer.cancel();
        return;
      }
      
      try {
        final ip = _ipController.text.trim();
        final response = await http.get(
          Uri.parse('http://$ip/status'),
        ).timeout(const Duration(seconds: 2));
        
        if (response.statusCode != 200) {
          setState(() {
            _isConnected = false;
          });
          _showSnackBar('Connection lost', isError: true);
          timer.cancel();
        }
      } catch (e) {
        // Keep connection status as is
      }
    });
  }

  void _disconnect() {
    setState(() {
      _isConnected = false;
      _videoStreamUrl = '';
    });
    _connectionCheckTimer?.cancel();
    _showSnackBar('Disconnected');
  }

  Future<void> _sendMovementCommand(String direction) async {
    if (!_isConnected || _ipController.text.isEmpty) return;

    // Debounce commands to avoid overwhelming the device
    _commandDebounceTimer?.cancel();
    _commandDebounceTimer = Timer(const Duration(milliseconds: 100), () async {
      final ip = _ipController.text.trim();
      final speedValue = (_speed * 100).toInt(); // Convert to 0-100
      
      try {
        final url = 'http://$ip/move?dir=$direction&speed=$speedValue';
        await http.get(Uri.parse(url)).timeout(
          const Duration(seconds: 1),
        );
        
        setState(() {
          _lastDirection = direction;
        });
      } catch (e) {
        // Silent fail for movement commands to avoid UI disruption
        debugPrint('Movement command failed: $e');
      }
    });
  }

  Future<void> _stopMovement() async {
    if (!_isConnected || _ipController.text.isEmpty) return;

    final ip = _ipController.text.trim();
    
    try {
      final url = 'http://$ip/move?dir=stop&speed=0';
      await http.get(Uri.parse(url)).timeout(
        const Duration(seconds: 1),
      );
      
      setState(() {
        _lastDirection = 'stop';
      });
    } catch (e) {
      debugPrint('Stop command failed: $e');
    }
  }

  void _showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red.shade700 : Colors.green.shade700,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  String _getSpeedLevel(double speed) {
    if (speed < 0.33) return 'Low';
    if (speed < 0.67) return 'Medium';
    return 'High';
  }

  Color _getSpeedColor() {
    if (_speed < 0.33) return Colors.green;
    if (_speed < 0.67) return Colors.orange;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.black.withOpacity(0.5),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Camera Control',
          style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: _isConnected ? Colors.green.shade700.withOpacity(0.9) : Colors.red.shade700.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.white,
                    width: 1.5,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      _isConnected ? Icons.wifi : Icons.wifi_off,
                      size: 16,
                      color: Colors.white,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      _isConnected ? 'Connected' : 'Disconnected',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      body: _buildStackLayout(),
    );
  }

  Widget _buildStackLayout() {
    return Stack(
      children: [
        // Full-screen video feed background
        Positioned.fill(
          child: Container(
            color: Colors.black,
            child: _buildVideoFeed(),
          ),
        ),

        // Top IP input bar (collapsible)
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: SafeArea(
            bottom: false,
            child: Container(
              margin: const EdgeInsets.only(top: 56), // Below AppBar
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.7),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _ipController,
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            labelText: 'Camera IP Address',
                            labelStyle: TextStyle(color: Colors.grey.shade300),
                            hintText: '192.168.1.100',
                            hintStyle: TextStyle(color: Colors.grey.shade600),
                            prefixIcon: const Icon(Icons.camera_alt, color: Colors.white70),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(color: Colors.white30),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(color: Colors.white30),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(color: Colors.white),
                            ),
                            filled: true,
                            fillColor: Colors.white.withOpacity(0.1),
                            isDense: true,
                            contentPadding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                          keyboardType: TextInputType.url,
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: _isCheckingConnection ? null : _connectToCamera,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green.shade600,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: _isCheckingConnection
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(Icons.link),
                      ),
                      if (_isConnected) ...[
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: _disconnect,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red.shade600,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Icon(Icons.link_off),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),

        // Bottom control panel with joystick and speed
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.5),
                    Colors.black.withOpacity(0.8),
                  ],
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Speed Control
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.white24),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Speed Control',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: _getSpeedColor(),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  _speedLevel,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              const Icon(Icons.speed, size: 18, color: Colors.white70),
                              Expanded(
                                child: SliderTheme(
                                  data: SliderThemeData(
                                    activeTrackColor: _getSpeedColor(),
                                    inactiveTrackColor: Colors.white24,
                                    thumbColor: _getSpeedColor(),
                                    overlayColor: _getSpeedColor().withOpacity(0.3),
                                  ),
                                  child: Slider(
                                    value: _speed,
                                    onChanged: (value) {
                                      setState(() {
                                        _speed = value;
                                        _speedLevel = _getSpeedLevel(value);
                                      });
                                    },
                                    min: 0.0,
                                    max: 1.0,
                                    divisions: 10,
                                  ),
                                ),
                              ),
                              Text(
                                '${(_speed * 100).toInt()}%',
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Direction indicator
                    if (_lastDirection.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.white24),
                        ),
                        child: Text(
                          'Direction: ${_lastDirection.replaceAll('_', ' ').toUpperCase()}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.white70,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    
                    if (_lastDirection.isNotEmpty) const SizedBox(height: 12),

                    // Joystick
                    CustomJoystick(
                      size: MediaQuery.of(context).size.width > 600 ? 180 : 160,
                      backgroundColor: Colors.black.withOpacity(0.5),
                      innerCircleColor: Theme.of(context).primaryColor,
                      onDirectionChanged: (degrees, distance) {
                        if (distance < 0.1) {
                          _stopMovement();
                          return;
                        }

                        String direction = _getDirection(degrees);
                        _sendMovementCommand(direction);
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildVideoFeed() {
    if (!_isConnected || _videoStreamUrl.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.videocam_off,
              size: 80,
              color: Colors.grey.shade600,
            ),
            const SizedBox(height: 16),
            Text(
              'No video feed available',
              style: TextStyle(
                color: Colors.grey.shade400,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Connect to camera to view live feed',
              style: TextStyle(
                color: Colors.grey.shade500,
                fontSize: 14,
              ),
            ),
          ],
        ),
      );
    }

    return Stack(
      children: [
        // Video stream
        Image.network(
          _videoStreamUrl,
          fit: BoxFit.contain,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(
                    value: loadingProgress.expectedTotalBytes != null
                        ? loadingProgress.cumulativeBytesLoaded /
                            loadingProgress.expectedTotalBytes!
                        : null,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Loading video feed...',
                    style: TextStyle(
                      color: Colors.grey.shade400,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            );
          },
          errorBuilder: (context, error, stackTrace) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 60,
                    color: Colors.red.shade400,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Failed to load video feed',
                    style: TextStyle(
                      color: Colors.grey.shade400,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Text(
                      'Check camera URL and network connection',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.grey.shade500,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        
        // Overlay info
        Positioned(
          top: 8,
          right: 8,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.6),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.videocam,
                  size: 16,
                  color: Colors.white,
                ),
                const SizedBox(width: 6),
                Text(
                  'LIVE',
                  style: TextStyle(
                    color: Colors.red.shade400,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  String _getDirection(double degrees) {
    // Normalize degrees to 0-360
    degrees = degrees % 360;
    if (degrees < 0) degrees += 360;

    // Map degrees to 8 directions
    if (degrees >= 337.5 || degrees < 22.5) return 'up';
    if (degrees >= 22.5 && degrees < 67.5) return 'up_right';
    if (degrees >= 67.5 && degrees < 112.5) return 'right';
    if (degrees >= 112.5 && degrees < 157.5) return 'down_right';
    if (degrees >= 157.5 && degrees < 202.5) return 'down';
    if (degrees >= 202.5 && degrees < 247.5) return 'down_left';
    if (degrees >= 247.5 && degrees < 292.5) return 'left';
    if (degrees >= 292.5 && degrees < 337.5) return 'up_left';
    
    return 'stop';
  }
}

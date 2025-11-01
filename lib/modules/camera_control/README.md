# Camera Control Feature

## Overview
The Camera Control module provides real-time control of IoT camera devices with live video streaming and directional control through an intuitive joystick interface.

## Features

### 1. **Camera Connection**
- Enter camera IP address in a dedicated text field
- Automatic saving of last used IP using SharedPreferences
- Connect/Disconnect buttons with status indicators
- Connection status displayed with visual badges (Connected/Disconnected)
- Automatic connection health monitoring

### 2. **Live Video Feed**
- Real-time video streaming via HTTP/MJPEG
- Multiple streaming endpoint support:
  - `http://<ip>:81/stream`
  - `http://<ip>/video`
  - `http://<ip>/stream`
  - `http://<ip>/mjpeg`
- Responsive video display with proper aspect ratio
- Loading indicators and error handling
- "LIVE" overlay indicator on video feed
- Placeholder display when no feed is available

### 3. **Joystick Control**
- Custom-built joystick widget with 8-directional control
- Smooth gesture-based control
- Visual direction indicators (arrows)
- Real-time direction display
- Automatic stop on release
- Supports diagonal movements:
  - up, down, left, right
  - up_right, up_left, down_right, down_left

### 4. **Speed Control**
- Slider-based speed adjustment (0-100%)
- Three speed levels with color-coded indicators:
  - **Low** (0-33%): Green
  - **Medium** (33-67%): Orange
  - **High** (67-100%): Red
- Speed value integrated with movement commands

### 5. **Responsive Layout**
- **Portrait Mode**: Vertical layout with video feed taking center stage
- **Landscape Mode**: Side-by-side layout with controls on the right
- Automatic orientation detection and layout adjustment

## Technical Implementation

### HTTP Commands
Movement commands are sent to the IoT device using the following format:
```
http://<camera_ip>/move?dir=<direction>&speed=<speed>
```

**Parameters:**
- `dir`: Direction (up, down, left, right, up_left, up_right, down_left, down_right, stop)
- `speed`: Speed value (0-100)

**Example:**
```
http://192.168.1.100/move?dir=up&speed=75
```

### Command Debouncing
- Commands are debounced by 100ms to prevent overwhelming the IoT device
- Smooth control without lag

### Connection Monitoring
- Periodic health checks every 10 seconds
- Automatic disconnection detection
- Status endpoint: `http://<ip>/status`

## UI Components

### Color Scheme
- Primary Color: Theme Green (#4CAF50)
- Connection Status:
  - Connected: Green (#4CAF50)
  - Disconnected: Red
- Speed Levels: Green → Orange → Red

### Status Indicators
1. **Connection Badge**: Top-right of app bar
2. **Live Indicator**: Top-right of video feed
3. **Speed Badge**: Next to speed control
4. **Direction Display**: Above joystick

## Usage Instructions

1. **Connect to Camera:**
   - Enter the camera's IP address (e.g., 192.168.1.100)
   - Tap "Connect" button
   - Wait for connection confirmation

2. **View Live Feed:**
   - Video feed appears automatically after connection
   - Rotate device for landscape mode if needed

3. **Control Camera:**
   - Adjust speed using the slider
   - Drag joystick in desired direction
   - Camera moves in real-time
   - Release joystick to stop

4. **Disconnect:**
   - Tap "Disconnect" button when done
   - IP address remains saved for next session

## Navigation

Access the Camera Control screen from:
- **Home Screen** → Quick Actions → "Live Camera Feed" (📹)

## Dependencies

- `shared_preferences`: ^2.3.3 - For saving camera IP
- `http`: ^1.2.0 - For HTTP requests
- Custom joystick widget (no external dependencies)

## File Structure

```
lib/
├── modules/
│   └── camera_control/
│       └── camera_control_screen.dart
└── widgets/
    └── joystick/
        └── custom_joystick.dart
```

## IoT Device Requirements

Your IoT camera device should support:

1. **HTTP Endpoints:**
   - Video stream: `/stream`, `/video`, or `/mjpeg`
   - Movement control: `/move?dir=<direction>&speed=<speed>`
   - Status check: `/status` (optional)

2. **Response Format:**
   - Stream: MJPEG format
   - Control: 200 OK on success

## Troubleshooting

### Video Feed Not Loading
- Verify camera IP address
- Check network connectivity
- Ensure camera is powered on
- Try alternative stream endpoints
- Check camera supports MJPEG streaming

### Movement Commands Not Working
- Verify camera supports HTTP control
- Check firewall settings
- Ensure correct IP address
- Test endpoints manually using browser

### Connection Lost
- Check WiFi connection
- Verify camera is still powered
- Re-enter IP and reconnect
- Check for IP address changes

## Future Enhancements

- [ ] RTSP stream support
- [ ] Preset positions
- [ ] Pan/tilt speed profiles
- [ ] Recording functionality
- [ ] Multiple camera support
- [ ] Touch gestures on video feed
- [ ] Zoom controls
- [ ] Night vision toggle

## API Reference

### Movement Directions
- `up` - Move camera up
- `down` - Move camera down
- `left` - Move camera left
- `right` - Move camera right
- `up_left` - Move camera diagonally up-left
- `up_right` - Move camera diagonally up-right
- `down_left` - Move camera diagonally down-left
- `down_right` - Move camera diagonally down-right
- `stop` - Stop camera movement

### Speed Values
- Range: 0-100
- 0: Stop
- 1-33: Low speed
- 34-66: Medium speed
- 67-100: High speed

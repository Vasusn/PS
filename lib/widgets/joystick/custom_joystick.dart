import 'package:flutter/material.dart';
import 'dart:math' as math;

class CustomJoystick extends StatefulWidget {
  final double size;
  final Function(double degrees, double distance) onDirectionChanged;
  final Color backgroundColor;
  final Color innerCircleColor;

  const CustomJoystick({
    super.key,
    this.size = 200,
    required this.onDirectionChanged,
    this.backgroundColor = Colors.grey,
    this.innerCircleColor = Colors.blue,
  });

  @override
  State<CustomJoystick> createState() => _CustomJoystickState();
}

class _CustomJoystickState extends State<CustomJoystick> {
  Offset _position = Offset.zero;
  bool _isDragging = false;

  void _updatePosition(Offset localPosition) {
    final center = Offset(widget.size / 2, widget.size / 2);
    final offset = localPosition - center;
    final distance = offset.distance;
    final maxDistance = widget.size / 2 - 30; // Leave some margin

    Offset newPosition;
    if (distance > maxDistance) {
      // Constrain to circle boundary
      final angle = math.atan2(offset.dy, offset.dx);
      newPosition = Offset(
        math.cos(angle) * maxDistance,
        math.sin(angle) * maxDistance,
      );
    } else {
      newPosition = offset;
    }

    setState(() {
      _position = newPosition;
    });

    // Calculate angle in degrees (0-360) where 0 is right, 90 is down
    final angle = math.atan2(_position.dy, _position.dx);
    final degrees = (angle * 180 / math.pi + 360) % 360;
    
    // Calculate normalized distance (0-1)
    final normalizedDistance = _position.distance / maxDistance;

    widget.onDirectionChanged(degrees, normalizedDistance);
  }

  void _resetPosition() {
    setState(() {
      _position = Offset.zero;
      _isDragging = false;
    });
    widget.onDirectionChanged(0, 0);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanStart: (details) {
        setState(() {
          _isDragging = true;
        });
        _updatePosition(details.localPosition);
      },
      onPanUpdate: (details) {
        _updatePosition(details.localPosition);
      },
      onPanEnd: (details) {
        _resetPosition();
      },
      child: Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: widget.backgroundColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 10,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Stack(
          children: [
            // Direction indicators
            Center(
              child: CustomPaint(
                size: Size(widget.size, widget.size),
                painter: DirectionIndicatorPainter(),
              ),
            ),
            // Inner draggable circle
            Positioned(
              left: widget.size / 2 + _position.dx - 30,
              top: widget.size / 2 + _position.dy - 30,
              child: Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: widget.innerCircleColor,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(_isDragging ? 0.4 : 0.2),
                      blurRadius: _isDragging ? 12 : 6,
                      spreadRadius: _isDragging ? 2 : 0,
                    ),
                  ],
                ),
                child: Icon(
                  Icons.control_camera,
                  color: Colors.white,
                  size: _isDragging ? 32 : 28,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DirectionIndicatorPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 40;

    // Draw cross lines
    canvas.drawLine(
      Offset(center.dx, center.dy - radius),
      Offset(center.dx, center.dy + radius),
      paint,
    );
    canvas.drawLine(
      Offset(center.dx - radius, center.dy),
      Offset(center.dx + radius, center.dy),
      paint,
    );

    // Draw diagonal lines
    final diagonalOffset = radius * 0.7;
    canvas.drawLine(
      Offset(center.dx - diagonalOffset, center.dy - diagonalOffset),
      Offset(center.dx + diagonalOffset, center.dy + diagonalOffset),
      paint,
    );
    canvas.drawLine(
      Offset(center.dx + diagonalOffset, center.dy - diagonalOffset),
      Offset(center.dx - diagonalOffset, center.dy + diagonalOffset),
      paint,
    );

    // Draw direction arrows
    final arrowPaint = Paint()
      ..color = Colors.white.withOpacity(0.5)
      ..style = PaintingStyle.fill;

    // Up arrow
    _drawArrow(canvas, center, arrowPaint, 0, -radius + 15);
    // Down arrow
    _drawArrow(canvas, center, arrowPaint, math.pi, radius - 15);
    // Left arrow
    _drawArrow(canvas, center, arrowPaint, -math.pi / 2, -radius + 15);
    // Right arrow
    _drawArrow(canvas, center, arrowPaint, math.pi / 2, radius - 15);
  }

  void _drawArrow(Canvas canvas, Offset center, Paint paint, double rotation, double offset) {
    final path = Path();
    path.moveTo(0, -8);
    path.lineTo(-5, 4);
    path.lineTo(5, 4);
    path.close();

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(rotation);
    canvas.translate(0, offset);
    canvas.drawPath(path, paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

import 'package:flutter/material.dart';

class BottomNavigationWidget extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTap;
  
  const BottomNavigationWidget({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 393,
      height: 100,
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color.fromRGBO(10, 14, 18, 0.1),
            offset: Offset(0, 1),
            blurRadius: 82,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        children: [
          // Main navbar
          Container(
            width: 393,
            height: 80,
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Menu wrapper with 5 icons
                Container(
                  width: 329,
                  height: 80,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildNavItem(0, _buildMixerIcon()),
                      _buildNavItem(1, _buildYourMixIcon()),
                      _buildNavItem(2, _buildEventsIcon()),
                      _buildNavItem(3, _buildBlindMixIcon()),
                      _buildNavItem(4, _buildProfileIcon()),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Home indicator
          Container(
            width: 393,
            height: 20,
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(10, 11, 10, 8),
            child: Center(
              child: Container(
                width: 140,
                height: 6,
                decoration: BoxDecoration(
                  color: const Color(0xFFD9D9D9),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(int index, Widget iconWidget) {
    bool isSelected = selectedIndex == index;
    return GestureDetector(
      onTap: () => onTap(index),
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFFF8FB) : Colors.transparent,
          borderRadius: BorderRadius.circular(100),
        ),
        child: Center(child: iconWidget),
      ),
    );
  }

  // Icon builders matching the exact CSS design
  Widget _buildMixerIcon() {
    bool isSelected = selectedIndex == 0;
    Color iconColor = isSelected ? const Color(0xFF5E1053) : const Color(0xFF44464B);
    
    return SizedBox(
      width: 24,
      height: 24,
      child: CustomPaint(
        size: const Size(24, 24),
        painter: RadarIconPainter(color: iconColor),
      ),
    );
  }

  Widget _buildYourMixIcon() {
    bool isSelected = selectedIndex == 1;
    Color iconColor = isSelected ? const Color(0xFF5E1053) : const Color(0xFF44464B);
    
    return SizedBox(
      width: 24,
      height: 21.55,
      child: CustomPaint(
        size: const Size(24, 21.55),
        painter: HeartIconPainter(color: iconColor, filled: false),
      ),
    );
  }

  Widget _buildEventsIcon() {
    bool isSelected = selectedIndex == 2;
    Color iconColor = isSelected ? const Color(0xFF5E1053) : const Color(0xFF44464B);
    
    return SizedBox(
      width: 23,
      height: 23,
      child: CustomPaint(
        size: const Size(23, 23),
        painter: CalendarIconPainter(color: iconColor),
      ),
    );
  }

  Widget _buildBlindMixIcon() {
    bool isSelected = selectedIndex == 3;
    Color iconColor = isSelected ? const Color(0xFF5E1053) : const Color(0xFF44464B);
    
    return SizedBox(
      width: 24,
      height: 24,
      child: CustomPaint(
        size: const Size(24, 24),
        painter: EyeIconPainter(color: iconColor, filled: false),
      ),
    );
  }

  Widget _buildProfileIcon() {
    bool isSelected = selectedIndex == 4;
    Color iconColor = isSelected ? const Color(0xFF5E1053) : const Color(0xFF44464B);
    
    return SizedBox(
      width: 24,
      height: 24,
      child: CustomPaint(
        size: const Size(24, 24),
        painter: ProfileIconPainter(color: iconColor),
      ),
    );
  }
}

// Custom painters for exact CSS design recreation
class RadarIconPainter extends CustomPainter {
  final Color color;

  RadarIconPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.575;

    final center = Offset(size.width / 2, size.height / 2);

    // Outer circle
    canvas.drawCircle(
      center,
      size.width * 0.27,
      paint,
    );

    // Inner circle
    canvas.drawCircle(
      center,
      size.width * 0.15,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class CalendarIconPainter extends CustomPainter {
  final Color color;

  CalendarIconPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;

    // Calendar main rectangle
    final rect = Rect.fromLTWH(
      size.width * 0.15,
      size.height * 0.25,
      size.width * 0.7,
      size.height * 0.5,
    );
    canvas.drawRect(rect, paint);

    // Top left hook line
    paint.strokeWidth = 1.725;
    canvas.drawLine(
      Offset(size.width * 0.35, size.height * 0.15),
      Offset(size.width * 0.35, size.height * 0.35),
      paint,
    );

    // Top right hook line
    canvas.drawLine(
      Offset(size.width * 0.65, size.height * 0.15),
      Offset(size.width * 0.65, size.height * 0.35),
      paint,
    );

    // Center horizontal line
    paint.strokeWidth = 1.5;
    canvas.drawLine(
      Offset(size.width * 0.15, size.height * 0.45),
      Offset(size.width * 0.85, size.height * 0.45),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class ProfileIconPainter extends CustomPainter {
  final Color color;

  ProfileIconPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final center = Offset(size.width / 2, size.height / 2);

    // Outer circle
    canvas.drawCircle(center, size.width * 0.42, paint);

    // Head circle
    canvas.drawCircle(
      Offset(size.width / 2, size.height * 0.35),
      size.width * 0.12,
      paint,
    );

    // Body/shoulders arc
    final bodyPath = Path();
    bodyPath.addArc(
      Rect.fromCenter(
        center: Offset(size.width / 2, size.height * 0.7),
        width: size.width * 0.5,
        height: size.height * 0.3,
      ),
      3.14159, // π radians (180 degrees)
      3.14159, // π radians (180 degrees)
    );
    canvas.drawPath(bodyPath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class HeartIconPainter extends CustomPainter {
  final Color color;
  final bool filled;

  HeartIconPainter({required this.color, required this.filled});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = filled ? PaintingStyle.fill : PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final path = Path();
    
    // Create heart shape
    final width = size.width;
    final height = size.height;
    
    path.moveTo(width / 2, height * 0.9);
    
    // Left curve
    path.cubicTo(
      width * 0.15, height * 0.6,
      width * 0.15, height * 0.25,
      width * 0.35, height * 0.25,
    );
    
    // Top left to center
    path.cubicTo(
      width * 0.42, height * 0.25,
      width / 2, height * 0.35,
      width / 2, height * 0.45,
    );
    
    // Center to top right
    path.cubicTo(
      width / 2, height * 0.35,
      width * 0.58, height * 0.25,
      width * 0.65, height * 0.25,
    );
    
    // Right curve
    path.cubicTo(
      width * 0.85, height * 0.25,
      width * 0.85, height * 0.6,
      width / 2, height * 0.9,
    );

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class EyeIconPainter extends CustomPainter {
  final Color color;
  final bool filled;

  EyeIconPainter({required this.color, required this.filled});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.65;

    final center = Offset(size.width / 2, size.height / 2);

    // Eye outline (almond shape)
    final eyePath = Path();
    eyePath.moveTo(size.width * 0.1, size.height * 0.5);
    eyePath.quadraticBezierTo(
      size.width * 0.5, size.height * 0.15,
      size.width * 0.9, size.height * 0.5,
    );
    eyePath.quadraticBezierTo(
      size.width * 0.5, size.height * 0.85,
      size.width * 0.1, size.height * 0.5,
    );
    
    canvas.drawPath(eyePath, paint);

    // Pupil (center circle)
    paint.strokeWidth = 1.5;
    canvas.drawCircle(center, size.width * 0.15, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../constants/app_constants.dart';

class AnimatedBackground extends StatefulWidget {
  final Widget child;
  final AnimationType type;
  final Color? primaryColor;
  final Color? secondaryColor;
  final int particleCount;
  final double animationSpeed;

  const AnimatedBackground({
    super.key,
    required this.child,
    this.type = AnimationType.particles,
    this.primaryColor,
    this.secondaryColor,
    this.particleCount = 50,
    this.animationSpeed = 1.0,
  });

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

enum AnimationType {
  particles,
  geometric,
  waves,
  combined,
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late AnimationController _secondaryController;
  late List<Particle> _particles;
  late List<GeometricShape> _shapes;
  
  final math.Random _random = math.Random();

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _initializeParticles();
    _initializeShapes();
  }

  void _initializeAnimations() {
    _controller = AnimationController(
      duration: Duration(milliseconds: (20000 / widget.animationSpeed).round()),
      vsync: this,
    );
    
    _secondaryController = AnimationController(
      duration: Duration(milliseconds: (15000 / widget.animationSpeed).round()),
      vsync: this,
    );

    _controller.repeat();
    _secondaryController.repeat();
  }

  void _initializeParticles() {
    // Optimize particle count based on device capabilities
    final optimizedCount = widget.particleCount > 50 ? 50 : widget.particleCount;
    
    _particles = List.generate(
      optimizedCount,
      (index) => Particle(
        x: _random.nextDouble(),
        y: _random.nextDouble(),
        size: _random.nextDouble() * 3 + 1,
        speed: _random.nextDouble() * 0.5 + 0.1,
        direction: _random.nextDouble() * 2 * math.pi,
        opacity: _random.nextDouble() * 0.6 + 0.2,
        color: _getRandomColor(),
      ),
    );
  }

  void _initializeShapes() {
    _shapes = List.generate(
      8,
      (index) => GeometricShape(
        x: _random.nextDouble(),
        y: _random.nextDouble(),
        size: _random.nextDouble() * 40 + 20,
        rotation: _random.nextDouble() * 2 * math.pi,
        rotationSpeed: (_random.nextDouble() - 0.5) * 0.02,
        scale: _random.nextDouble() * 0.5 + 0.5,
        scaleSpeed: (_random.nextDouble() - 0.5) * 0.01,
        opacity: _random.nextDouble() * 0.3 + 0.1,
        color: _getRandomColor(),
        shapeType: GeometricShapeType.values[_random.nextInt(GeometricShapeType.values.length)],
      ),
    );
  }

  Color _getRandomColor() {
    final colors = [
      widget.primaryColor ?? AppColors.primary,
      widget.secondaryColor ?? AppColors.secondary,
      AppColors.accent,
      AppColors.primaryDark,
      AppColors.secondaryDark,
      AppColors.accentDark,
    ];
    return colors[_random.nextInt(colors.length)];
  }

  @override
  void dispose() {
    _controller.dispose();
    _secondaryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background
        Container(
          color: Colors.white,
        ),
        
        // Animated elements
        AnimatedBuilder(
          animation: Listenable.merge([_controller, _secondaryController]),
          builder: (context, child) {
            return CustomPaint(
              painter: _BackgroundPainter(
                particles: _particles,
                shapes: _shapes,
                animationValue: _controller.value,
                secondaryAnimationValue: _secondaryController.value,
                type: widget.type,
              ),
              size: Size.infinite,
            );
          },
        ),
        
        // Content
        widget.child,
      ],
    );
  }
}

class Particle {
  double x;
  double y;
  double size;
  double speed;
  double direction;
  double opacity;
  Color color;

  Particle({
    required this.x,
    required this.y,
    required this.size,
    required this.speed,
    required this.direction,
    required this.opacity,
    required this.color,
  });
}

class GeometricShape {
  double x;
  double y;
  double size;
  double rotation;
  double rotationSpeed;
  double scale;
  double scaleSpeed;
  double opacity;
  Color color;
  GeometricShapeType shapeType;

  GeometricShape({
    required this.x,
    required this.y,
    required this.size,
    required this.rotation,
    required this.rotationSpeed,
    required this.scale,
    required this.scaleSpeed,
    required this.opacity,
    required this.color,
    required this.shapeType,
  });
}

enum GeometricShapeType {
  circle,
  triangle,
  square,
  diamond,
}

class _BackgroundPainter extends CustomPainter {
  final List<Particle> particles;
  final List<GeometricShape> shapes;
  final double animationValue;
  final double secondaryAnimationValue;
  final AnimationType type;

  _BackgroundPainter({
    required this.particles,
    required this.shapes,
    required this.animationValue,
    required this.secondaryAnimationValue,
    required this.type,
  });

  @override
  void paint(Canvas canvas, Size size) {
    switch (type) {
      case AnimationType.particles:
        _drawParticles(canvas, size);
        break;
      case AnimationType.geometric:
        _drawGeometricShapes(canvas, size);
        break;
      case AnimationType.waves:
        _drawWaves(canvas, size);
        break;
      case AnimationType.combined:
        _drawParticles(canvas, size);
        _drawGeometricShapes(canvas, size);
        _drawWaves(canvas, size);
        break;
    }
  }

  void _drawParticles(Canvas canvas, Size size) {
    for (final particle in particles) {
      final paint = Paint()
        ..color = particle.color.withOpacity(particle.opacity)
        ..style = PaintingStyle.fill;

      // Update particle position
      particle.x += math.cos(particle.direction) * particle.speed * 0.01;
      particle.y += math.sin(particle.direction) * particle.speed * 0.01;

      // Wrap around screen
      if (particle.x < 0) particle.x = 1;
      if (particle.x > 1) particle.x = 0;
      if (particle.y < 0) particle.y = 1;
      if (particle.y > 1) particle.y = 0;

      canvas.drawCircle(
        Offset(particle.x * size.width, particle.y * size.height),
        particle.size,
        paint,
      );
    }
  }

  void _drawGeometricShapes(Canvas canvas, Size size) {
    for (final shape in shapes) {
      final paint = Paint()
        ..color = shape.color.withOpacity(shape.opacity)
        ..style = PaintingStyle.fill;

      // Update shape properties
      shape.rotation += shape.rotationSpeed;
      shape.scale += shape.scaleSpeed;

      // Keep scale between 0.3 and 1.2
      if (shape.scale < 0.3) shape.scaleSpeed = shape.scaleSpeed.abs();
      if (shape.scale > 1.2) shape.scaleSpeed = -shape.scaleSpeed.abs();

      final center = Offset(shape.x * size.width, shape.y * size.height);
      final scaledSize = shape.size * shape.scale;

      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate(shape.rotation);

      switch (shape.shapeType) {
        case GeometricShapeType.circle:
          canvas.drawCircle(
            Offset.zero,
            scaledSize / 2,
            paint,
          );
          break;
        case GeometricShapeType.triangle:
          _drawTriangle(canvas, scaledSize, paint);
          break;
        case GeometricShapeType.square:
          canvas.drawRect(
            Rect.fromCenter(
              center: Offset.zero,
              width: scaledSize,
              height: scaledSize,
            ),
            paint,
          );
          break;
        case GeometricShapeType.diamond:
          _drawDiamond(canvas, scaledSize, paint);
          break;
      }

      canvas.restore();
    }
  }

  void _drawTriangle(Canvas canvas, double size, Paint paint) {
    final path = Path();
    path.moveTo(0, -size / 2);
    path.lineTo(-size / 2, size / 2);
    path.lineTo(size / 2, size / 2);
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawDiamond(Canvas canvas, double size, Paint paint) {
    final path = Path();
    path.moveTo(0, -size / 2);
    path.lineTo(size / 2, 0);
    path.lineTo(0, size / 2);
    path.lineTo(-size / 2, 0);
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawWaves(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primary.withOpacity(0.15)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    // Draw multiple wave layers
    for (int i = 0; i < 3; i++) {
      final waveOffset = animationValue * 2 * math.pi + i * math.pi / 3;
      final amplitude = 20 + i * 10;
      final frequency = 0.01 + i * 0.005;
      
      final path = Path();
      bool isFirst = true;
      
      for (double x = 0; x <= size.width; x += 2) {
        final y = size.height * 0.3 + 
                 math.sin(x * frequency + waveOffset) * amplitude +
                 i * 50;
        
        if (isFirst) {
          path.moveTo(x, y);
          isFirst = false;
        } else {
          path.lineTo(x, y);
        }
      }
      
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    if (oldDelegate is _BackgroundPainter) {
      return oldDelegate.animationValue != animationValue ||
             oldDelegate.secondaryAnimationValue != secondaryAnimationValue;
    }
    return true;
  }
}

// Specialized background widgets for different screens
class ParticleBackground extends StatelessWidget {
  final Widget child;
  final Color? primaryColor;
  final Color? secondaryColor;

  const ParticleBackground({
    super.key,
    required this.child,
    this.primaryColor,
    this.secondaryColor,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBackground(
      type: AnimationType.particles,
      primaryColor: primaryColor,
      secondaryColor: secondaryColor,
      particleCount: 60,
      animationSpeed: 1.2,
      child: child,
    );
  }
}

class GeometricBackground extends StatelessWidget {
  final Widget child;
  final Color? primaryColor;
  final Color? secondaryColor;

  const GeometricBackground({
    super.key,
    required this.child,
    this.primaryColor,
    this.secondaryColor,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBackground(
      type: AnimationType.geometric,
      primaryColor: primaryColor,
      secondaryColor: secondaryColor,
      particleCount: 0,
      animationSpeed: 0.8,
      child: child,
    );
  }
}

class WaveBackground extends StatelessWidget {
  final Widget child;
  final Color? primaryColor;
  final Color? secondaryColor;

  const WaveBackground({
    super.key,
    required this.child,
    this.primaryColor,
    this.secondaryColor,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBackground(
      type: AnimationType.waves,
      primaryColor: primaryColor,
      secondaryColor: secondaryColor,
      particleCount: 0,
      animationSpeed: 1.0,
      child: child,
    );
  }
}

class CombinedBackground extends StatelessWidget {
  final Widget child;
  final Color? primaryColor;
  final Color? secondaryColor;

  const CombinedBackground({
    super.key,
    required this.child,
    this.primaryColor,
    this.secondaryColor,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBackground(
      type: AnimationType.combined,
      primaryColor: primaryColor,
      secondaryColor: secondaryColor,
      particleCount: 40,
      animationSpeed: 1.0,
      child: child,
    );
  }
}

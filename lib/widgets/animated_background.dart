import 'package:flutter/material.dart';

class AnimatedBackgroundWidget extends StatefulWidget {
  final Widget child;
  final bool showParticles;

  const AnimatedBackgroundWidget({
    super.key,
    required this.child,
    this.showParticles = true,
  });

  @override
  State<AnimatedBackgroundWidget> createState() =>
      _AnimatedBackgroundWidgetState();
}

class _AnimatedBackgroundWidgetState extends State<AnimatedBackgroundWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          // BACKGROUND OF ABOUT ME SECTION
          colors: [
            const Color.fromARGB(255, 0, 0, 0),
            const Color.fromARGB(221, 0, 0, 0).withOpacity(0.3),

            // const Color.fromARGB(255, 9, 8, 8),
            // // const Color(0xFF302B63),
            // const Color.fromARGB(255, 4, 4, 9),
          ],
        ),
      ),
      child: Stack(
        children: [
          // Particle Effects - only show if enabled
          if (widget.showParticles) ...[
            Positioned.fill(
              child: Opacity(
                opacity: 0.6,
                child: BubblesBackground(
                  direction: BubblesDirection.up,
                  bubbleCount: 30,
                  bubbleRadius: 20,
                  bubbleColor: Colors.white.withOpacity(0.1),
                ),
              ),
            ),

            // Floating Particles
            Positioned.fill(
              child: ParticleField(
                particleCount: 15,
                particleColor: const Color(0xFF8b5cf6),
                child: const SizedBox.shrink(),
              ),
            ),
          ],

          // Content
          widget.child,
        ],
      ),
    );
  }
}

class BubblesBackground extends StatefulWidget {
  final BubblesDirection direction;
  final int bubbleCount;
  final double bubbleRadius;
  final Color bubbleColor;

  const BubblesBackground({
    super.key,
    required this.direction,
    required this.bubbleCount,
    required this.bubbleRadius,
    required this.bubbleColor,
  });

  @override
  State<BubblesBackground> createState() => _BubblesBackgroundState();
}

class _BubblesBackgroundState extends State<BubblesBackground>
    with TickerProviderStateMixin {
  late List<Bubble> bubbles;
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    bubbles = List.generate(
      widget.bubbleCount,
      (index) => Bubble(
        x: (index * 137.5) % 100.0,
        y: 100.0 + (index * 23.7),
        radius: widget.bubbleRadius * (0.5 + (index % 5) * 0.2),
        speed: 0.5 + (index % 3) * 0.3,
      ),
    );
    _controller = AnimationController(
      duration: const Duration(seconds: 20),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          painter: BubblePainter(
            bubbles: bubbles,
            progress: _controller.value,
            direction: widget.direction,
            color: widget.bubbleColor,
          ),
          child: Container(),
        );
      },
    );
  }
}

class Bubble {
  final double x;
  final double y;
  final double radius;
  final double speed;

  Bubble({
    required this.x,
    required this.y,
    required this.radius,
    required this.speed,
  });
}

enum BubblesDirection { up, down }

class BubblePainter extends CustomPainter {
  final List<Bubble> bubbles;
  final double progress;
  final BubblesDirection direction;
  final Color color;

  BubblePainter({
    required this.bubbles,
    required this.progress,
    required this.direction,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    for (final bubble in bubbles) {
      final double yOffset = direction == BubblesDirection.up
          ? -progress * (size.height + bubble.radius * 2)
          : progress * (size.height + bubble.radius * 2);

      final double y =
          (bubble.y + yOffset) % (size.height + bubble.radius * 2) -
          bubble.radius;
      final double x = bubble.x * size.width / 100;

      final paint = Paint()
        ..color = color
        ..style = PaintingStyle.fill
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2);

      canvas.drawCircle(Offset(x, y), bubble.radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class ParticleField extends StatefulWidget {
  final Widget child;
  final int particleCount;
  final Color particleColor;

  const ParticleField({
    super.key,
    required this.child,
    this.particleCount = 50,
    this.particleColor = Colors.white,
  });

  @override
  State<ParticleField> createState() => _ParticleFieldState();
}

class _ParticleFieldState extends State<ParticleField>
    with TickerProviderStateMixin {
  late List<Particle> particles;
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    particles = List.generate(
      widget.particleCount,
      (index) => Particle(
        x: (index * 73.7) % 100.0,
        y: (index * 41.3) % 100.0,
        size: 1.0 + (index % 4) * 0.5,
        speedX: (index % 3 - 1) * 0.2,
        speedY: (index % 3 - 1) * 0.2,
      ),
    );
    _controller = AnimationController(
      duration: const Duration(seconds: 30),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return CustomPaint(
              painter: ParticlePainter(
                particles: particles,
                progress: _controller.value,
                color: widget.particleColor.withOpacity(0.3),
              ),
              child: Container(),
            );
          },
        ),
        widget.child,
      ],
    );
  }
}

class Particle {
  final double x;
  final double y;
  final double size;
  final double speedX;
  final double speedY;

  Particle({
    required this.x,
    required this.y,
    required this.size,
    required this.speedX,
    required this.speedY,
  });
}

class ParticlePainter extends CustomPainter {
  final List<Particle> particles;
  final double progress;
  final Color color;

  ParticlePainter({
    required this.particles,
    required this.progress,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    for (final particle in particles) {
      final double x = (particle.x + particle.speedX * progress * 100) % 100;
      final double y = (particle.y + particle.speedY * progress * 100) % 100;

      canvas.drawCircle(
        Offset(x * size.width / 100, y * size.height / 100),
        particle.size,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

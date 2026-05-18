import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio/main.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key, required this.onNavigateToContact});

  final VoidCallback? onNavigateToContact;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        minHeight: MediaQuery.of(context).size.height,
      ),
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          //STARTING
          colors: [
            Color(0xFF0F0C29),
            Color(0xFF0F2027),
            //Color(0xFF24243E)
          ],
        ),
      ),
      child: Stack(
        children: [
          // Main Content
          Center(
            child: SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: MediaQuery.of(context).size.height,
                ),
                child: IntrinsicHeight(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 20,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Floating Developer Image/Avatar
                          Container(
                                width: MediaQuery.of(context).size.width < 600
                                    ? 130
                                    : 170,
                                height: MediaQuery.of(context).size.width < 600
                                    ? 130
                                    : 170,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.blue.withOpacity(0.5),
                                      blurRadius: 30,
                                      spreadRadius: 5,
                                    ),
                                  ],
                                ),
                                child: ClipOval(
                                  child: Image.asset(
                                   'assets/images/profile.png',
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        color: Colors.white.withOpacity(0.1),
                                        child: const Icon(
                                          Icons.person,
                                          size: 80,
                                          color: Colors.white,
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              )
                              .animate()
                              .scale(
                                duration: 1200.ms,
                                curve: Curves.elasticOut,
                              )
                              .then()
                              .shimmer(duration: 2000.ms),

                          const SizedBox(height: 30),

                          // Animated Text
                          Text(
                                'Hi, I\'m\nIbad-ur-Rehman',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.poppins(
                                  fontSize:
                                      MediaQuery.of(context).size.width < 400
                                      ? 18
                                      : MediaQuery.of(context).size.width < 600
                                      ? 24
                                      : 40,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  height: 1.2,
                                  shadows: [
                                    Shadow(
                                      color: Colors.blue.withOpacity(0.5),
                                      blurRadius: 10,
                                      offset: const Offset(0, 5),
                                    ),
                                  ],
                                ),
                              )
                              .animate()
                              .fadeIn(duration: 1400.ms)
                              .slideX(
                                begin: -0.2,
                                end: 0,
                                duration: 1200.ms,
                                curve: Curves.easeOutCubic,
                              ),

                          const SizedBox(height: 15),

                          Text(
                                'Expert Flutter Developer',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.poppins(
                                  fontSize:
                                      MediaQuery.of(context).size.width < 600
                                      ? 16
                                      : 20,
                                  color: Colors.white.withOpacity(0.8),
                                ),
                              )
                              .animate()
                              .fadeIn(duration: 1000.ms, delay: 200.ms)
                              .slideX(duration: 800.ms, begin: -0.3, end: 0),

                          const SizedBox(height: 40),

                          // CTA Buttons
                          Wrap(
                                alignment: WrapAlignment.center,
                                spacing: 15,
                                runSpacing: 15,
                                children: [
                                  _buildAnimatedButton(
                                    context,
                                    'View My Work',
                                    Colors.blue,
                                    () {},
                                  ),
                                  _buildAnimatedButton(
                                    context,
                                    'Get in Touch',
                                    Colors.transparent,
                                    () {
                                      if (onNavigateToContact != null) {
                                        onNavigateToContact!();
                                      }
                                    },
                                    borderColor: Colors.white,
                                  ),
                                ],
                              )
                              .animate()
                              .fadeIn(duration: 1000.ms, delay: 400.ms)
                              .slideY(duration: 800.ms, begin: 0.3, end: 0),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Floating 3D Elements
          Positioned(
            top: 100,
            right: isMobile(context) ? 10 : 50,
            child: _FloatingCube(size: 30),
          ),
          Positioned(
            bottom: 150,
            left: isMobile(context) ? 20 : 80,
            child: _FloatingSphere(size: 43),
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedButton(
    BuildContext context,
    String text,
    Color color,
    VoidCallback onPressed, {
    Color? borderColor,
  }) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onPressed,
        child:
            AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 15,
                  ),
                  decoration: BoxDecoration(
                    color: color,
                    border: borderColor != null
                        ? Border.all(color: borderColor, width: 2)
                        : null,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: color.withOpacity(0.3),
                        blurRadius: 15,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Text(
                    text,
                    style: GoogleFonts.poppins(
                      color: borderColor != null ? Colors.white : Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                )
                .animate(
                  onPlay: (controller) => controller.repeat(reverse: true),
                )
                .scale(
                  duration: 2000.ms,
                  begin: const Offset(1, 1),
                  end: const Offset(1.05, 1.05),
                ),
      ),
    );
  }
}

class _FloatingCube extends StatefulWidget {
  final double size;

  const _FloatingCube({required this.size});

  @override
  State<_FloatingCube> createState() => _FloatingCubeState();
}

class _FloatingCubeState extends State<_FloatingCube>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 4),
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
        return Transform.rotate(
          angle: _controller.value * 2 * 3.14159,
          child: Container(
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF4f46e5), Color(0xFF7c3aed)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF4f46e5).withOpacity(0.3),
                  blurRadius: 25,
                  spreadRadius: 8,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _FloatingSphere extends StatefulWidget {
  final double size;

  const _FloatingSphere({required this.size});

  @override
  State<_FloatingSphere> createState() => _FloatingSphereState();
}

class _FloatingSphereState extends State<_FloatingSphere>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);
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
        return Transform.translate(
          offset: Offset(0, _controller.value * -30),
          child: Container(
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const RadialGradient(
                colors: [Color(0xFFa855f7), Color(0xFF6366f1)],
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFa855f7).withOpacity(0.4),
                  blurRadius: 25,
                  spreadRadius: 8,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

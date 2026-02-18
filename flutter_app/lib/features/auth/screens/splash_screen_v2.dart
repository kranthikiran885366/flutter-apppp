import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

class SplashScreenV2 extends StatefulWidget {
  const SplashScreenV2({Key? key}) : super(key: key);

  @override
  State<SplashScreenV2> createState() => _SplashScreenV2State();
}

class _SplashScreenV2State extends State<SplashScreenV2>
    with TickerProviderStateMixin {
  late AnimationController _flashController;
  late AnimationController _logoController;
  late AnimationController _textController;

  @override
  void initState() {
    super.initState();
    _flashController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _logoController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _textController = AnimationController(
      duration: const Duration(milliseconds: 1800),
      vsync: this,
    );

    _startAnimations();
  }

  void _startAnimations() async {
    // Start flash animation
    await _flashController.forward();

    // Start logo scale animation
    _logoController.forward();

    // Start text fade-in
    _textController.forward();

    // Navigate after all animations complete
    await Future.delayed(const Duration(milliseconds: 3500));
    if (mounted) {
      context.go('/onboarding');
    }
  }

  @override
  void dispose() {
    _flashController.dispose();
    _logoController.dispose();
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFF0A0E27),
              const Color(0xFF1A1F4B),
              const Color(0xFF0A0E27),
            ],
          ),
        ),
        child: Stack(
          children: [
            // Background image
            Positioned.fill(
              child: Image.asset(
                'assets/images/splash_3_flash.jpg',
                fit: BoxFit.cover,
              ).animate().fadeIn(duration: 600.ms),
            ),

            // Flash overlay animation
            Positioned.fill(
              child: AnimatedBuilder(
                animation: _flashController,
                builder: (context, child) {
                  return Container(
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        center: Alignment.center,
                        radius: _flashController.value * 3,
                        colors: [
                          const Color(0xFF00D9FF).withOpacity(0.6),
                          const Color(0xFF9D4EDD).withOpacity(
                            0.3 * (1 - _flashController.value),
                          ),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // Content
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Logo with scale animation
                  ScaleTransition(
                    scale: Tween<double>(begin: 0.5, end: 1.0).animate(
                      CurvedAnimation(
                        parent: _logoController,
                        curve: Curves.elasticOut,
                      ),
                    ),
                    child: Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF9D4EDD).withOpacity(0.6),
                            blurRadius: 30,
                            spreadRadius: 5,
                          ),
                          BoxShadow(
                            color: const Color(0xFF3A86FF).withOpacity(0.4),
                            blurRadius: 20,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(60),
                        child: Image.asset(
                          'assets/images/app_icon_1.jpg',
                          fit: BoxFit.cover,
                        ),
                      ),
                    )
                        .animate()
                        .shimmer(
                          duration: 2000.ms,
                          color: const Color(0xFF00D9FF),
                        ),
                  ),
                  const SizedBox(height: 40),

                  // App name with fade animation
                  FadeTransition(
                    opacity: Tween<double>(begin: 0, end: 1).animate(
                      CurvedAnimation(
                        parent: _textController,
                        curve: Curves.easeInOut,
                      ),
                    ),
                    child: Column(
                      children: [
                        ShaderMask(
                          shaderCallback: (bounds) => LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              const Color(0xFF9D4EDD),
                              const Color(0xFF3A86FF),
                              const Color(0xFF00D9FF),
                            ],
                          ).createShader(bounds),
                          child: const Text(
                            'EventHub',
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              letterSpacing: 1.5,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Discover. Book. Experience.',
                          style: TextStyle(
                            fontSize: 14,
                            color: const Color(0xFFB0B3D9),
                            letterSpacing: 0.8,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 60),

                  // Loading indicator
                  SizedBox(
                    width: 50,
                    height: 50,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        const Color(0xFF00D9FF).withOpacity(0.7),
                      ),
                    ),
                  ).animate().fadeIn(duration: 800.ms),
                ],
              ),
            ),

            // Particle effects
            ..._buildParticles(),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildParticles() {
    return [
      Positioned(
        top: 50,
        left: 30,
        child: _buildParticle(size: 8, color: const Color(0xFF9D4EDD)),
      ),
      Positioned(
        top: 100,
        right: 50,
        child: _buildParticle(size: 6, color: const Color(0xFF3A86FF)),
      ),
      Positioned(
        bottom: 150,
        left: 40,
        child: _buildParticle(size: 7, color: const Color(0xFF00D9FF)),
      ),
      Positioned(
        bottom: 200,
        right: 60,
        child: _buildParticle(size: 5, color: const Color(0xFF9D4EDD)),
      ),
    ];
  }

  Widget _buildParticle({
    required double size,
    required Color color,
  }) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withOpacity(0.6),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.4),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
    )
        .animate(onPlay: (controller) => controller.repeat())
        .scaleXY(
          begin: 1,
          end: 1.5,
          duration: 2000.ms,
        )
        .fadeOut(duration: 1000.ms, delay: 1000.ms);
  }
}

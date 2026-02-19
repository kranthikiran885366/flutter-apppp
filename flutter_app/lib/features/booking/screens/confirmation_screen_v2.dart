import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

class ConfirmationScreenV2 extends StatefulWidget {
  final String bookingId;
  
  const ConfirmationScreenV2({
    Key? key,
    required this.bookingId,
  }) : super(key: key);

  @override
  State<ConfirmationScreenV2> createState() => _ConfirmationScreenV2State();
}

class _ConfirmationScreenV2State extends State<ConfirmationScreenV2>
    with TickerProviderStateMixin {
  late AnimationController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    _confettiController.forward();
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: const Color(0xFF0A0E27),
        body: Stack(
          children: [
            // Background image
            Positioned.fill(
              child: Image.asset(
                'assets/images/booking_success.jpg',
                fit: BoxFit.cover,
              ).animate().fadeIn(duration: 600.ms),
            ),

            // Gradient overlay
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      const Color(0xFF0A0E27).withOpacity(0.4),
                      const Color(0xFF0A0E27).withOpacity(0.95),
                    ],
                  ),
                ),
              ),
            ),

            // Confetti animation
            ..._buildConfetti(),

            // Main content
            SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: SizedBox(
                height: MediaQuery.of(context).size.height,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Success icon with animation
                    ScaleTransition(
                      scale: Tween<double>(begin: 0, end: 1).animate(
                        CurvedAnimation(
                          parent: _confettiController,
                          curve: const Interval(0, 0.6, curve: Curves.elasticOut),
                        ),
                      ),
                      child: Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Color(0xFF00FF88),
                              Color(0xFF00D9FF),
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF00FF88).withOpacity(0.5),
                              blurRadius: 40,
                              spreadRadius: 10,
                            ),
                            BoxShadow(
                              color: const Color(0xFF00D9FF).withOpacity(0.3),
                              blurRadius: 30,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.check_rounded,
                          size: 60,
                          color: Colors.white,
                        ),
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Success text
                    Text(
                      'Booking Confirmed!',
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 28,
                          ),
                      textAlign: TextAlign.center,
                    )
                        .animate()
                        .fadeIn(duration: 600.ms, delay: 600.ms),

                    const SizedBox(height: 12),

                    Text(
                      'Your tickets have been booked successfully',
                      style: TextStyle(
                        fontSize: 14,
                        color: const Color(0xFFB0B3D9),
                      ),
                      textAlign: TextAlign.center,
                    )
                        .animate()
                        .fadeIn(duration: 600.ms, delay: 700.ms),

                    const SizedBox(height: 40),

                    // Booking details card
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: const Color(0xFF1A1F4B),
                          border: Border.all(
                            color: const Color(0xFF00D9FF).withOpacity(0.3),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF00D9FF).withOpacity(0.1),
                              blurRadius: 20,
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            _buildDetailRow(
                              label: 'Event',
                              value: 'Music Festival 2024',
                              icon: Icons.music_note,
                            ),
                            const SizedBox(height: 16),
                            _buildDetailRow(
                              label: 'Date & Time',
                              value: 'Apr 15, 2024 • 7:00 PM',
                              icon: Icons.calendar_today,
                            ),
                            const SizedBox(height: 16),
                            _buildDetailRow(
                              label: 'Ticket Type',
                              value: 'VIP - 2 Tickets',
                              icon: Icons.confirmation_num,
                            ),
                            const SizedBox(height: 16),
                            _buildDetailRow(
                              label: 'Booking ID',
                              value: '#BK-2024-5847',
                              icon: Icons.tag,
                              valueColor: const Color(0xFF00D9FF),
                            ),
                            const SizedBox(height: 16),
                            Container(
                              height: 1,
                              color: const Color(0xFF9D4EDD).withOpacity(0.2),
                            ),
                            const SizedBox(height: 16),
                            _buildDetailRow(
                              label: 'Total Amount',
                              value: '\$170.00',
                              icon: Icons.payment,
                              valueColor: const Color(0xFF00FF88),
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ],
                        ),
                      ),
                    )
                        .animate()
                        .slideInUp(duration: 600.ms, delay: 800.ms),

                    const SizedBox(height: 30),

                    // QR Code section
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: Colors.white,
                        ),
                        child: Column(
                          children: [
                            // QR Code placeholder
                            Container(
                              width: 200,
                              height: 200,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: Colors.grey[200],
                              ),
                              child: Image.asset(
                                'assets/images/app_icon_1.jpg',
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'Show this QR code at the venue',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[600],
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                        .animate()
                        .slideInUp(duration: 600.ms, delay: 900.ms),

                    const SizedBox(height: 40),

                    // Action buttons
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          // Download button
                          Container(
                            width: double.infinity,
                            height: 54,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFF9D4EDD),
                                  Color(0xFF3A86FF),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFF9D4EDD).withOpacity(0.4),
                                  blurRadius: 15,
                                  spreadRadius: 2,
                                ),
                              ],
                            ),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: () {},
                                borderRadius: BorderRadius.circular(12),
                                child: const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.download, color: Colors.white),
                                    SizedBox(width: 8),
                                    Text(
                                      'Download Tickets',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          )
                              .animate()
                              .slideInUp(duration: 600.ms, delay: 1000.ms),

                          const SizedBox(height: 12),

                          // Share button
                          Container(
                            width: double.infinity,
                            height: 54,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: const Color(0xFF9D4EDD).withOpacity(0.3),
                              ),
                              color: const Color(0xFF1A1F4B),
                            ),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: () {},
                                borderRadius: BorderRadius.circular(12),
                                child: const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.share,
                                      color: Color(0xFF00D9FF),
                                    ),
                                    SizedBox(width: 8),
                                    Text(
                                      'Share with Friends',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF00D9FF),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          )
                              .animate()
                              .slideInUp(duration: 600.ms, delay: 1100.ms),

                          const SizedBox(height: 12),

                          // Home button
                          Container(
                            width: double.infinity,
                            height: 54,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: const Color(0xFF1A1F4B),
                            ),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: () => context.go('/home'),
                                borderRadius: BorderRadius.circular(12),
                                child: const Center(
                                  child: Text(
                                    'Back to Home',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white70,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          )
                              .animate()
                              .slideInUp(duration: 600.ms, delay: 1200.ms),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow({
    required String label,
    required String value,
    required IconData icon,
    Color? valueColor,
    double fontSize = 13,
    FontWeight fontWeight = FontWeight.w500,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon, size: 16, color: const Color(0xFF9D4EDD)),
            const SizedBox(width: 12),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: const Color(0xFFB0B3D9),
              ),
            ),
          ],
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: fontWeight,
            color: valueColor ?? Colors.white,
          ),
        ),
      ],
    );
  }

  List<Widget> _buildConfetti() {
    return List.generate(20, (index) {
      final random = index % 3;
      final colors = [
        const Color(0xFF9D4EDD),
        const Color(0xFF3A86FF),
        const Color(0xFF00D9FF),
      ];

      return Positioned(
        left: (index * 50) % (MediaQuery.of(context).size.width),
        top: -10,
        child: ScaleTransition(
          scale: Tween<double>(begin: 1, end: 0).animate(
            CurvedAnimation(
              parent: _confettiController,
              curve: const Interval(0.3, 1, curve: Curves.easeIn),
            ),
          ),
          child: SlideTransition(
            position: Tween<Offset>(
              begin: Offset.zero,
              end: Offset(
                (index.isEven ? 0.5 : -0.5),
                2.5,
              ),
            ).animate(
              CurvedAnimation(
                parent: _confettiController,
                curve: const Interval(0.3, 1, curve: Curves.easeIn),
              ),
            ),
            child: Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: colors[random],
                boxShadow: [
                  BoxShadow(
                    color: colors[random].withOpacity(0.6),
                    blurRadius: 10,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

class EventDetailScreenV2 extends StatefulWidget {
  final String eventId;
  
  const EventDetailScreenV2({
    Key? key,
    required this.eventId,
  }) : super(key: key);

  @override
  State<EventDetailScreenV2> createState() => _EventDetailScreenV2State();
}

class _EventDetailScreenV2State extends State<EventDetailScreenV2> {
  final ScrollController _scrollController = ScrollController();
  double _appBarOpacity = 0;
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      setState(() {
        _appBarOpacity = (_scrollController.offset / 200).clamp(0.0, 1.0);
      });
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E27),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF0A0E27).withOpacity(_appBarOpacity),
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xFF1A1F4B).withOpacity(0.8),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => context.pop(),
              borderRadius: BorderRadius.circular(20),
              child: const Icon(Icons.arrow_back, color: Colors.white),
            ),
          ),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF1A1F4B).withOpacity(0.8),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {},
                borderRadius: BorderRadius.circular(20),
                child: const Icon(Icons.share, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            // Banner image with overlay
            Stack(
              children: [
                Container(
                  height: 350,
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF9D4EDD).withOpacity(0.3),
                        blurRadius: 30,
                      ),
                    ],
                  ),
                  child: Image.asset(
                    'assets/images/featured_event_1.jpg',
                    fit: BoxFit.cover,
                  ),
                ),
                Container(
                  height: 350,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        const Color(0xFF0A0E27).withOpacity(0.7),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 20,
                  left: 20,
                  right: 20,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Music Festival 2024',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                const Icon(
                                  Icons.location_on,
                                  color: Color(0xFF00D9FF),
                                  size: 16,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  'Madison Square Garden, NYC',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: const Color(0xFFB0B3D9),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _isFavorite = !_isFavorite;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _isFavorite
                                ? const Color(0xFFFF3B5C)
                                : const Color(0xFF1A1F4B),
                            border: Border.all(
                              color: _isFavorite
                                  ? const Color(0xFFFF3B5C)
                                  : const Color(0xFF9D4EDD).withOpacity(0.3),
                            ),
                          ),
                          child: Icon(
                            _isFavorite
                                ? Icons.favorite
                                : Icons.favorite_outline,
                            color: _isFavorite ? Colors.white : Colors.white70,
                            size: 20,
                          ),
                        ),
                      )
                          .animate()
                          .scaleXY(begin: 0.8, end: 1, duration: 500.ms),
                    ],
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Event info chips
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _buildInfoChip(
                        icon: Icons.calendar_today,
                        text: 'Apr 15, 2024',
                        color: const Color(0xFF9D4EDD),
                      ),
                      _buildInfoChip(
                        icon: Icons.access_time,
                        text: '7:00 PM',
                        color: const Color(0xFF3A86FF),
                      ),
                      _buildInfoChip(
                        icon: Icons.people,
                        text: '5.2K Attendees',
                        color: const Color(0xFF00D9FF),
                      ),
                    ],
                  ).animate().slideInUp(duration: 500.ms, delay: 100.ms),

                  const SizedBox(height: 24),

                  // Description
                  const Text(
                    'About Event',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Experience the ultimate music festival with world-class performances from top artists. Enjoy live entertainment, food trucks, and amazing atmosphere throughout the night.',
                    style: TextStyle(
                      fontSize: 14,
                      color: const Color(0xFFB0B3D9),
                      height: 1.6,
                    ),
                  ).animate().fadeIn(duration: 600.ms, delay: 150.ms),

                  const SizedBox(height: 24),

                  // Organizer info
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: const Color(0xFF1A1F4B),
                      border: Border.all(
                        color: const Color(0xFF9D4EDD).withOpacity(0.2),
                      ),
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFF9D4EDD),
                                  Color(0xFF3A86FF),
                                ],
                              ),
                            ),
                            child: Image.asset(
                              'assets/images/organizer_avatar.jpg',
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'EventPro Productions',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  const Icon(Icons.star,
                                      size: 14, color: Color(0xFFFFA500)),
                                  const SizedBox(width: 4),
                                  Text(
                                    '4.8 (245 reviews)',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: const Color(0xFFB0B3D9),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                              color: const Color(0xFF00D9FF),
                            ),
                          ),
                          child: const Text(
                            'Follow',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF00D9FF),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ).animate().slideInUp(duration: 500.ms, delay: 200.ms),

                  const SizedBox(height: 24),

                  // Ticket pricing
                  const Text(
                    'Ticket Options',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...[
                    {
                      'name': 'Standard',
                      'price': '\$45',
                      'seats': '500 Available'
                    },
                    {
                      'name': 'VIP',
                      'price': '\$85',
                      'seats': '150 Available'
                    },
                    {
                      'name': 'Premium',
                      'price': '\$125',
                      'seats': '50 Available'
                    },
                  ].map((ticket) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: const Color(0xFF1A1F4B),
                        border: Border.all(
                          color: const Color(0xFF9D4EDD).withOpacity(0.2),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                ticket['name'] ?? '',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                ticket['seats'] ?? '',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: const Color(0xFFB0B3D9),
                                ),
                              ),
                            ],
                          ),
                          Text(
                            ticket['price'] ?? '',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF00D9FF),
                            ),
                          ),
                        ],
                      ),
                    )
                        .animate()
                        .slideInLeft(
                          duration: 500.ms,
                          delay: 250.ms,
                        );
                  }).toList(),

                  const SizedBox(height: 24),

                  // Reviews section
                  const Text(
                    'Reviews',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...[1, 2].map((index) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: const Color(0xFF1A1F4B),
                        border: Border.all(
                          color: const Color(0xFF3A86FF).withOpacity(0.2),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(20),
                                child: Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xFF9D4EDD),
                                        Color(0xFF3A86FF),
                                      ],
                                    ),
                                  ),
                                  child: Image.asset(
                                    'assets/images/organizer_avatar.jpg',
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'John Doe',
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    Row(
                                      children: List.generate(
                                        5,
                                        (i) => Icon(
                                          Icons.star,
                                          size: 12,
                                          color: i < 4
                                              ? const Color(0xFFFFA500)
                                              : Colors.grey,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                '2 days ago',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: const Color(0xFFB0B3D9),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Amazing event! Great organization and wonderful performances.',
                            style: TextStyle(
                              fontSize: 12,
                              color: const Color(0xFFB0B3D9),
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    )
                        .animate()
                        .slideInUp(
                          duration: 500.ms,
                          delay: (300 + index * 50).ms,
                        );
                  }).toList(),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 16,
          bottom: 16 + MediaQuery.of(context).padding.bottom,
        ),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1F4B),
          border: Border(
            top: BorderSide(
              color: const Color(0xFF9D4EDD).withOpacity(0.2),
            ),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Price',
                      style: TextStyle(
                        fontSize: 12,
                        color: const Color(0xFFB0B3D9),
                      ),
                    ),
                    const Text(
                      'From \$45',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: () => context.go('/seat-selection'),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 14,
                    ),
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
                    child: const Text(
                      'Book Now',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                )
                    .animate()
                    .scaleXY(begin: 0.9, end: 1, duration: 500.ms),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoChip({
    required IconData icon,
    required String text,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: color.withOpacity(0.15),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 6),
          Text(
            text,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

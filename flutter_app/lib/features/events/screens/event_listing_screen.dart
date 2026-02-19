import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../config/app_theme.dart';

class EventListingScreen extends StatefulWidget {
  const EventListingScreen({Key? key}) : super(key: key);

  @override
  State<EventListingScreen> createState() => _EventListingScreenState();
}

class _EventListingScreenState extends State<EventListingScreen> {
  final TextEditingController _searchController = TextEditingController();
  late List<Map<String, dynamic>> events;
  late List<Map<String, dynamic>> filteredEvents;

  @override
  void initState() {
    super.initState();
    events = _generateMockEvents();
    filteredEvents = events;
  }

  List<Map<String, dynamic>> _generateMockEvents() {
    return [
      {
        'id': '1',
        'title': 'Summer Music Festival 2024',
        'date': 'June 15, 2024',
        'location': 'Central Park, NYC',
        'price': '\$45',
        'rating': 4.8,
        'image': 'assets/images/featured_event_1.jpg',
        'category': 'Music'
      },
      {
        'id': '2',
        'title': 'Tech Conference 2024',
        'date': 'June 20, 2024',
        'location': 'San Francisco',
        'price': '\$99',
        'rating': 4.9,
        'image': 'assets/images/featured_event_2.jpg',
        'category': 'Tech'
      },
      {
        'id': '3',
        'title': 'Basketball Championship',
        'date': 'June 25, 2024',
        'location': 'Madison Square Garden',
        'price': '\$65',
        'rating': 4.7,
        'image': 'assets/images/featured_event_3.jpg',
        'category': 'Sports'
      },
      {
        'id': '4',
        'title': 'Food & Wine Expo',
        'date': 'July 1, 2024',
        'location': 'Downtown LA',
        'price': '\$35',
        'rating': 4.6,
        'image': 'assets/images/event_placeholder.jpg',
        'category': 'Food'
      },
      {
        'id': '5',
        'title': 'Art Exhibition Opening',
        'date': 'July 5, 2024',
        'location': 'MoMA, NYC',
        'price': '\$25',
        'rating': 4.9,
        'image': 'assets/images/home_hero.jpg',
        'category': 'Art'
      },
      {
        'id': '6',
        'title': 'Business Networking Summit',
        'date': 'July 10, 2024',
        'location': 'Hyatt Downtown',
        'price': '\$120',
        'rating': 4.5,
        'image': 'assets/images/organizer_dashboard.jpg',
        'category': 'Business'
      },
    ];
  }

  void _filterEvents(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredEvents = events;
      } else {
        filteredEvents = events
            .where((event) =>
                event['title'].toLowerCase().contains(query.toLowerCase()) ||
                event['category'].toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.darkBg,
      appBar: AppBar(
        backgroundColor: AppTheme.darkBg,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppTheme.neonPurple),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          'Browse Events',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Search Bar
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                decoration: BoxDecoration(
                  color: AppTheme.darkSurface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTheme.neonPurple.withOpacity(0.3)),
                ),
                child: TextField(
                  controller: _searchController,
                  onChanged: _filterEvents,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Search events...',
                    hintStyle: TextStyle(color: Colors.grey[600]),
                    prefixIcon: const Icon(Icons.search, color: AppTheme.neonBlue),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                ),
              ),
            ),
            // Events List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: filteredEvents.length,
                itemBuilder: (context, index) {
                  final event = filteredEvents[index];
                  return _buildEventCard(context, event);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEventCard(BuildContext context, Map<String, dynamic> event) {
    return GestureDetector(
      onTap: () => context.push('/event-detail/${event['id']}'),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: AppTheme.darkSurface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppTheme.neonPurple.withOpacity(0.2)),
        ),
        child: Row(
          children: [
            // Event Image
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                bottomLeft: Radius.circular(12),
              ),
              child: Image.asset(
                event['image'],
                width: 100,
                height: 100,
                fit: BoxFit.cover,
              ),
            ),
            // Event Details
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      event['title'],
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.calendar_today, size: 12, color: AppTheme.neonBlue),
                        const SizedBox(width: 4),
                        Text(
                          event['date'],
                          style: TextStyle(
                            color: Colors.grey[500],
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          event['price'],
                          style: const TextStyle(
                            color: AppTheme.neonBlue,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Row(
                          children: [
                            const Icon(Icons.star, size: 12, color: Colors.yellow),
                            const SizedBox(width: 4),
                            Text(
                              event['rating'].toString(),
                              style: const TextStyle(
                                color: Colors.yellow,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            // Arrow
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Icon(Icons.arrow_forward_ios, color: AppTheme.neonPurple.withOpacity(0.5), size: 14),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}

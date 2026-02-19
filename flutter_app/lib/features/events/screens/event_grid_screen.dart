import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../config/app_theme.dart';

class EventGridScreen extends StatefulWidget {
  const EventGridScreen({Key? key}) : super(key: key);

  @override
  State<EventGridScreen> createState() => _EventGridScreenState();
}

class _EventGridScreenState extends State<EventGridScreen> {
  late List<Map<String, dynamic>> events;

  @override
  void initState() {
    super.initState();
    events = _generateMockEvents();
  }

  List<Map<String, dynamic>> _generateMockEvents() {
    return [
      {
        'id': '1',
        'title': 'Summer Music Festival',
        'price': '\$45',
        'image': 'assets/images/featured_event_1.jpg',
      },
      {
        'id': '2',
        'title': 'Tech Conference',
        'price': '\$99',
        'image': 'assets/images/featured_event_2.jpg',
      },
      {
        'id': '3',
        'title': 'Basketball Championship',
        'price': '\$65',
        'image': 'assets/images/featured_event_3.jpg',
      },
      {
        'id': '4',
        'title': 'Food & Wine Expo',
        'price': '\$35',
        'image': 'assets/images/event_placeholder.jpg',
      },
      {
        'id': '5',
        'title': 'Art Exhibition',
        'price': '\$25',
        'image': 'assets/images/home_hero.jpg',
      },
      {
        'id': '6',
        'title': 'Business Summit',
        'price': '\$120',
        'image': 'assets/images/organizer_dashboard.jpg',
      },
    ];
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
          'Events Grid',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.85,
            ),
            itemCount: events.length,
            itemBuilder: (context, index) {
              final event = events[index];
              return _buildEventCard(context, event);
            },
          ),
        ),
      ),
    );
  }

  Widget _buildEventCard(BuildContext context, Map<String, dynamic> event) {
    return GestureDetector(
      onTap: () => context.push('/event-detail/${event['id']}'),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppTheme.neonPurple.withOpacity(0.2)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Event Image
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
              child: Stack(
                children: [
                  Image.asset(
                    event['image'],
                    width: double.infinity,
                    height: 140,
                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppTheme.darkBg.withOpacity(0.8),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.favorite_border,
                        color: AppTheme.neonPurple,
                        size: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Event Details
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      event['title'],
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Expanded(child: Container()),
                    Text(
                      event['price'],
                      style: const TextStyle(
                        color: AppTheme.neonBlue,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

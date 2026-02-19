import 'package:flutter/material.dart';
import 'package:event_hub/config/app_theme.dart';
import 'package:event_hub/features/common/widgets/gradient_button.dart';
import 'package:event_hub/features/common/widgets/glassmorphic_card.dart';
import 'package:event_hub/features/booking/screens/ticket_summary_screen.dart';

class SeatSelectionScreen extends StatefulWidget {
  final String eventId;
  
  const SeatSelectionScreen({
    Key? key,
    required this.eventId,
  }) : super(key: key);

  @override
  State<SeatSelectionScreen> createState() => _SeatSelectionScreenState();
}

class _SeatSelectionScreenState extends State<SeatSelectionScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  final Set<String> _selectedSeats = {};
  String _selectedSection = 'Standard';

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    )..forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _selectSeat(String seatId) {
    setState(() {
      if (_selectedSeats.contains(seatId)) {
        _selectedSeats.remove(seatId);
      } else {
        _selectedSeats.add(seatId);
      }
    });
  }

  void _proceedToPayment() {
    if (_selectedSeats.isNotEmpty) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => TicketSummaryScreen(
            selectedSeats: _selectedSeats.toList(),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.darkBackground,
      appBar: AppBar(
        title: const Text('Select Seats'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: FadeTransition(
        opacity: _animationController,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Screen Indicator
                Center(
                  child: Column(
                    children: [
                      Container(
                        width: 200,
                        height: 8,
                        decoration: BoxDecoration(
                          gradient: AppTheme.primaryGradient,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'STAGE',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppTheme.textSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                // Seat Layout
                _buildSeatLayout(),
                const SizedBox(height: 32),
                // Legend
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _LegendItem(
                      color: AppTheme.successGreen,
                      label: 'Available',
                    ),
                    _LegendItem(
                      color: AppTheme.errorRed,
                      label: 'Sold',
                    ),
                    _LegendItem(
                      color: AppTheme.primaryNeonPurple,
                      label: 'Selected',
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                // Ticket Types
                Text(
                  'Choose Ticket Type',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 100,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      _buildTicketTypeCard('Standard', '\$99'),
                      const SizedBox(width: 12),
                      _buildTicketTypeCard('VIP', '\$199'),
                      const SizedBox(width: 12),
                      _buildTicketTypeCard('Premium', '\$299'),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                // Summary
                GlassmorphicCard(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Selected Seats',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _selectedSeats.map((seat) {
                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              gradient: AppTheme.primaryGradient,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              seat,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          );
                        }).toList(),
                      ),
                      if (_selectedSeats.isEmpty)
                        Text(
                          'No seats selected',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total: ${_selectedSeats.length} seats',
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                          Text(
                            '\$${(99 * _selectedSeats.length).toStringAsFixed(2)}',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: AppTheme.primaryNeonPurple,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 80),
              ],
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          bottom: MediaQuery.of(context).padding.bottom + 16,
        ),
        child: GradientButton(
          label: 'Continue to Payment',
          onPressed: _selectedSeats.isNotEmpty ? _proceedToPayment : () {},
          fullWidth: true,
        ),
      ),
    );
  }

  Widget _buildSeatLayout() {
    const rows = 8;
    const seatsPerRow = 10;
    final seatGrid = <Widget>[];

    for (int row = 0; row < rows; row++) {
      final rowSeats = <Widget>[];
      for (int seat = 0; seat < seatsPerRow; seat++) {
        final seatId = '${String.fromCharCode(65 + row)}${seat + 1}';
        final isSelected = _selectedSeats.contains(seatId);
        final isSold = (row == 0 || row == 1) && seat >= 5;

        rowSeats.add(
          Expanded(
            child: GestureDetector(
              onTap: isSold ? null : () => _selectSeat(seatId),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  gradient: isSelected
                      ? AppTheme.primaryGradient
                      : isSold
                          ? LinearGradient(
                              colors: [
                                AppTheme.errorRed.withOpacity(0.5),
                                AppTheme.errorRed.withOpacity(0.3),
                              ],
                            )
                          : LinearGradient(
                              colors: [
                                AppTheme.successGreen.withOpacity(0.6),
                                AppTheme.successGreen.withOpacity(0.4),
                              ],
                            ),
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(
                    color: isSelected
                        ? AppTheme.primaryNeonPurple
                        : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: Center(
                  child: Text(
                    seatId,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      }
      seatGrid.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(children: rowSeats),
        ),
      );
    }

    return Column(children: seatGrid);
  }

  Widget _buildTicketTypeCard(String type, String price) {
    return GlassmorphicCard(
      gradient: _selectedSection == type
          ? AppTheme.primaryGradient
          : null,
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            type,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            price,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: AppTheme.primaryNeonPurple,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendItem({
    Key? key,
    required this.color,
    required this.label,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

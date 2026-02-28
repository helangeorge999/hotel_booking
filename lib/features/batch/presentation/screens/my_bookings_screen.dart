import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/date_helper.dart';
import '../../data/models/booking_model.dart';

class MyBookingsScreen extends StatelessWidget {
  const MyBookingsScreen({super.key});

  static final List<BookingModel> _sampleBookings = [
    BookingModel(
      id: 'STY2026001',
      hotelId: '1',
      hotelName: 'The Grand Palace',
      roomName: 'Deluxe Room',
      userId: 'user1',
      guestName: 'Guest User',
      guestEmail: 'guest@stayease.com',
      guestPhone: '9876543210',
      checkIn: DateTime.now().add(const Duration(days: 5)),
      checkOut: DateTime.now().add(const Duration(days: 8)),
      guests: 2,
      totalPrice: 25500,
      status: BookingStatus.confirmed,
      bookedAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    BookingModel(
      id: 'STY2026002',
      hotelId: '5',
      hotelName: 'Mountain View Resort',
      roomName: 'Valley View Room',
      userId: 'user1',
      guestName: 'Guest User',
      guestEmail: 'guest@stayease.com',
      guestPhone: '9876543210',
      checkIn: DateTime.now().subtract(const Duration(days: 10)),
      checkOut: DateTime.now().subtract(const Duration(days: 7)),
      guests: 2,
      totalPrice: 16500,
      status: BookingStatus.checkedOut,
      bookedAt: DateTime.now().subtract(const Duration(days: 15)),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: const Text('My Bookings'),
          bottom: const TabBar(
            labelColor: AppColors.primary,
            unselectedLabelColor: AppColors.textSecondary,
            indicatorColor: AppColors.primary,
            tabs: [
              Tab(text: 'Upcoming'),
              Tab(text: 'Past'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildBookingsList(
              _sampleBookings
                  .where((b) =>
                      b.status == BookingStatus.confirmed ||
                      b.status == BookingStatus.checkedIn)
                  .toList(),
              isUpcoming: true,
            ),
            _buildBookingsList(
              _sampleBookings
                  .where((b) =>
                      b.status == BookingStatus.checkedOut ||
                      b.status == BookingStatus.cancelled)
                  .toList(),
              isUpcoming: false,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBookingsList(List<BookingModel> bookings, {required bool isUpcoming}) {
    if (bookings.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isUpcoming ? Icons.calendar_today_outlined : Icons.history,
              size: 64,
              color: AppColors.textLight,
            ),
            const SizedBox(height: 16),
            Text(
              isUpcoming ? 'No upcoming bookings' : 'No past bookings',
              style: const TextStyle(
                fontSize: 16,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            if (isUpcoming)
              const Text(
                'Start exploring hotels to book your stay!',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.textLight,
                ),
              ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      itemCount: bookings.length,
      itemBuilder: (context, index) {
        return _BookingCard(booking: bookings[index]);
      },
    );
  }
}

class _BookingCard extends StatelessWidget {
  final BookingModel booking;

  const _BookingCard({required this.booking});

  Color _getStatusColor() {
    switch (booking.status) {
      case BookingStatus.confirmed:
        return AppColors.success;
      case BookingStatus.checkedIn:
        return AppColors.primary;
      case BookingStatus.checkedOut:
        return AppColors.textSecondary;
      case BookingStatus.cancelled:
        return AppColors.error;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppConstants.cardBorderRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    booking.hotelName,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: _getStatusColor().withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    booking.status.label,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: _getStatusColor(),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              booking.roomName,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 12),
            // Details row
            Row(
              children: [
                _buildInfo(Icons.calendar_today_outlined,
                    DateHelper.formatDateRange(booking.checkIn, booking.checkOut)),
                const SizedBox(width: 16),
                _buildInfo(Icons.nights_stay_outlined,
                    '${booking.nights} ${booking.nights == 1 ? "Night" : "Nights"}'),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                _buildInfo(Icons.person_outline, '${booking.guests} Guests'),
                const SizedBox(width: 16),
                _buildInfo(Icons.bed_outlined, '${booking.rooms} Room'),
              ],
            ),
            const Divider(height: 24),
            // Footer
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Booking ID',
                      style: TextStyle(
                        fontSize: 11,
                        color: AppColors.textLight,
                      ),
                    ),
                    Text(
                      '#${booking.id}',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
                Text(
                  DateHelper.formatCurrency(booking.totalPrice),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfo(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: AppColors.textSecondary),
        const SizedBox(width: 4),
        Text(
          text,
          style: const TextStyle(
            fontSize: 13,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

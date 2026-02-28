class BookingModel {
  final String id;
  final String hotelId;
  final String hotelName;
  final String roomName;
  final String userId;
  final String guestName;
  final String guestEmail;
  final String guestPhone;
  final DateTime checkIn;
  final DateTime checkOut;
  final int guests;
  final int rooms;
  final double totalPrice;
  final BookingStatus status;
  final DateTime bookedAt;

  const BookingModel({
    required this.id,
    required this.hotelId,
    required this.hotelName,
    required this.roomName,
    required this.userId,
    required this.guestName,
    required this.guestEmail,
    required this.guestPhone,
    required this.checkIn,
    required this.checkOut,
    required this.guests,
    this.rooms = 1,
    required this.totalPrice,
    this.status = BookingStatus.confirmed,
    required this.bookedAt,
  });

  int get nights => checkOut.difference(checkIn).inDays;
}

enum BookingStatus {
  confirmed,
  checkedIn,
  checkedOut,
  cancelled,
}

extension BookingStatusExtension on BookingStatus {
  String get label {
    switch (this) {
      case BookingStatus.confirmed:
        return 'Confirmed';
      case BookingStatus.checkedIn:
        return 'Checked In';
      case BookingStatus.checkedOut:
        return 'Checked Out';
      case BookingStatus.cancelled:
        return 'Cancelled';
    }
  }
}

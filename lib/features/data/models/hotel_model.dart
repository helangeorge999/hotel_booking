class HotelModel {
  final String id;
  final String name;
  final String description;
  final String location;
  final String address;
  final String imageUrl;
  final List<String> gallery;
  final double rating;
  final int reviewCount;
  final double pricePerNight;
  final String category;
  final List<String> amenities;
  final List<RoomModel> rooms;
  final double latitude;
  final double longitude;
  final bool isFeatured;

  const HotelModel({
    required this.id,
    required this.name,
    required this.description,
    required this.location,
    required this.address,
    required this.imageUrl,
    this.gallery = const [],
    required this.rating,
    this.reviewCount = 0,
    required this.pricePerNight,
    required this.category,
    this.amenities = const [],
    this.rooms = const [],
    this.latitude = 0.0,
    this.longitude = 0.0,
    this.isFeatured = false,
  });
}

class RoomModel {
  final String id;
  final String name;
  final String description;
  final double pricePerNight;
  final int maxGuests;
  final String bedType;
  final double roomSize;
  final List<String> amenities;
  final bool isAvailable;

  const RoomModel({
    required this.id,
    required this.name,
    required this.description,
    required this.pricePerNight,
    this.maxGuests = 2,
    required this.bedType,
    required this.roomSize,
    this.amenities = const [],
    this.isAvailable = true,
  });
}

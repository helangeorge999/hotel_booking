import '../models/hotel_model.dart';

class HotelRepository {
  static final List<HotelModel> _hotels = [
    HotelModel(
      id: '1',
      name: 'The Grand Palace',
      description:
          'Experience luxury at its finest at The Grand Palace. Nestled in the heart of Mumbai, this 5-star hotel offers breathtaking views of the Arabian Sea, world-class dining, and impeccable service. Each room is elegantly designed with modern amenities while preserving the charm of classic architecture.',
      location: 'Mumbai, Maharashtra',
      address: '123 Marine Drive, Colaba, Mumbai 400001',
      imageUrl: 'grand_palace',
      gallery: ['grand_palace_1', 'grand_palace_2', 'grand_palace_3'],
      rating: 4.8,
      reviewCount: 1243,
      pricePerNight: 8500,
      category: 'Luxury',
      amenities: ['WiFi', 'Pool', 'Spa', 'Restaurant', 'Gym', 'Bar', 'Parking', 'Room Service'],
      isFeatured: true,
      rooms: [
        RoomModel(
          id: '1a',
          name: 'Deluxe Room',
          description: 'Spacious room with city view, king-size bed, and luxury amenities.',
          pricePerNight: 8500,
          maxGuests: 2,
          bedType: 'King',
          roomSize: 35,
          amenities: ['WiFi', 'AC', 'TV', 'Mini Bar', 'Safe'],
        ),
        RoomModel(
          id: '1b',
          name: 'Premium Suite',
          description: 'Elegant suite with separate living area and panoramic sea view.',
          pricePerNight: 15000,
          maxGuests: 3,
          bedType: 'King',
          roomSize: 55,
          amenities: ['WiFi', 'AC', 'TV', 'Mini Bar', 'Safe', 'Jacuzzi', 'Balcony'],
        ),
        RoomModel(
          id: '1c',
          name: 'Royal Suite',
          description: 'The ultimate luxury experience with private terrace and butler service.',
          pricePerNight: 25000,
          maxGuests: 4,
          bedType: 'King',
          roomSize: 85,
          amenities: ['WiFi', 'AC', 'TV', 'Mini Bar', 'Safe', 'Jacuzzi', 'Balcony', 'Butler'],
        ),
      ],
    ),
    HotelModel(
      id: '2',
      name: 'Taj Lake Resort',
      description:
          'A serene retreat on the shores of Lake Pichola in Udaipur. Taj Lake Resort offers a royal experience with its heritage architecture, lush gardens, and world-class hospitality. Perfect for romantic getaways and cultural exploration.',
      location: 'Udaipur, Rajasthan',
      address: 'Lake Pichola, Udaipur 313001',
      imageUrl: 'taj_lake',
      gallery: ['taj_lake_1', 'taj_lake_2', 'taj_lake_3'],
      rating: 4.9,
      reviewCount: 856,
      pricePerNight: 12000,
      category: 'Resort',
      amenities: ['WiFi', 'Pool', 'Spa', 'Restaurant', 'Gym', 'Bar', 'Boat Ride', 'Garden'],
      isFeatured: true,
      rooms: [
        RoomModel(
          id: '2a',
          name: 'Lake View Room',
          description: 'Beautiful room overlooking Lake Pichola with traditional Rajasthani decor.',
          pricePerNight: 12000,
          maxGuests: 2,
          bedType: 'King',
          roomSize: 40,
          amenities: ['WiFi', 'AC', 'TV', 'Mini Bar', 'Lake View'],
        ),
        RoomModel(
          id: '2b',
          name: 'Heritage Suite',
          description: 'A royal suite with antique furnishings and private courtyard.',
          pricePerNight: 20000,
          maxGuests: 3,
          bedType: 'King',
          roomSize: 65,
          amenities: ['WiFi', 'AC', 'TV', 'Mini Bar', 'Courtyard', 'Bathtub'],
        ),
      ],
    ),
    HotelModel(
      id: '3',
      name: 'Tech Park Inn',
      description:
          'Modern business hotel located in the IT corridor of Bangalore. Ideal for business travelers, it offers state-of-the-art conference rooms, high-speed internet, and comfortable workspaces along with well-appointed rooms.',
      location: 'Bangalore, Karnataka',
      address: 'Whitefield Road, Bangalore 560066',
      imageUrl: 'tech_park',
      gallery: ['tech_park_1', 'tech_park_2'],
      rating: 4.3,
      reviewCount: 542,
      pricePerNight: 4500,
      category: 'Business',
      amenities: ['WiFi', 'Conference Room', 'Restaurant', 'Gym', 'Parking', 'Laundry'],
      rooms: [
        RoomModel(
          id: '3a',
          name: 'Standard Room',
          description: 'Comfortable room with work desk and ergonomic chair.',
          pricePerNight: 4500,
          maxGuests: 2,
          bedType: 'Queen',
          roomSize: 28,
          amenities: ['WiFi', 'AC', 'TV', 'Work Desk'],
        ),
        RoomModel(
          id: '3b',
          name: 'Executive Room',
          description: 'Upgraded room with lounge access and premium amenities.',
          pricePerNight: 6500,
          maxGuests: 2,
          bedType: 'King',
          roomSize: 38,
          amenities: ['WiFi', 'AC', 'TV', 'Work Desk', 'Lounge Access', 'Mini Bar'],
        ),
      ],
    ),
    HotelModel(
      id: '4',
      name: 'Backpacker\'s Haven',
      description:
          'Affordable and clean accommodation in the heart of Goa. Perfect for budget travelers and backpackers. Enjoy the vibrant nightlife, beautiful beaches, and friendly community atmosphere.',
      location: 'Goa',
      address: 'Anjuna Beach Road, Goa 403509',
      imageUrl: 'backpackers',
      gallery: ['backpackers_1', 'backpackers_2'],
      rating: 4.1,
      reviewCount: 1893,
      pricePerNight: 1200,
      category: 'Budget',
      amenities: ['WiFi', 'Restaurant', 'Parking', 'Laundry', 'Common Area'],
      rooms: [
        RoomModel(
          id: '4a',
          name: 'Dormitory Bed',
          description: 'Shared dormitory with personal locker and fresh linens.',
          pricePerNight: 600,
          maxGuests: 1,
          bedType: 'Single',
          roomSize: 8,
          amenities: ['WiFi', 'Fan', 'Locker'],
        ),
        RoomModel(
          id: '4b',
          name: 'Private Room',
          description: 'Cozy private room with attached bathroom.',
          pricePerNight: 1200,
          maxGuests: 2,
          bedType: 'Double',
          roomSize: 18,
          amenities: ['WiFi', 'AC', 'TV'],
        ),
      ],
    ),
    HotelModel(
      id: '5',
      name: 'Mountain View Resort',
      description:
          'Escape to the mountains at this stunning resort in Manali. Surrounded by pine forests and snow-capped peaks, enjoy adventure activities, cozy fireplaces, and authentic Himachali cuisine.',
      location: 'Manali, Himachal Pradesh',
      address: 'Old Manali Road, Manali 175131',
      imageUrl: 'mountain_view',
      gallery: ['mountain_view_1', 'mountain_view_2', 'mountain_view_3'],
      rating: 4.6,
      reviewCount: 678,
      pricePerNight: 5500,
      category: 'Resort',
      amenities: ['WiFi', 'Restaurant', 'Bonfire', 'Trekking', 'Parking', 'Room Service'],
      isFeatured: true,
      rooms: [
        RoomModel(
          id: '5a',
          name: 'Valley View Room',
          description: 'Room with stunning views of the Kullu Valley.',
          pricePerNight: 5500,
          maxGuests: 2,
          bedType: 'Queen',
          roomSize: 30,
          amenities: ['WiFi', 'Heater', 'TV', 'Valley View'],
        ),
        RoomModel(
          id: '5b',
          name: 'Wooden Cottage',
          description: 'Charming wooden cottage with fireplace and mountain views.',
          pricePerNight: 8000,
          maxGuests: 4,
          bedType: 'King + Twin',
          roomSize: 50,
          amenities: ['WiFi', 'Heater', 'TV', 'Fireplace', 'Balcony'],
        ),
      ],
    ),
    HotelModel(
      id: '6',
      name: 'The Artisan Boutique',
      description:
          'A charming boutique hotel in the artistic lanes of Jaipur. Each room is uniquely designed with local art and craftsmanship. Experience the pink city\'s culture with rooftop dining and curated city tours.',
      location: 'Jaipur, Rajasthan',
      address: 'Near Hawa Mahal, Jaipur 302002',
      imageUrl: 'artisan',
      gallery: ['artisan_1', 'artisan_2'],
      rating: 4.5,
      reviewCount: 432,
      pricePerNight: 3800,
      category: 'Boutique',
      amenities: ['WiFi', 'Restaurant', 'Rooftop', 'City Tour', 'Art Gallery', 'Parking'],
      rooms: [
        RoomModel(
          id: '6a',
          name: 'Artisan Room',
          description: 'Uniquely decorated room showcasing local Rajasthani art.',
          pricePerNight: 3800,
          maxGuests: 2,
          bedType: 'King',
          roomSize: 32,
          amenities: ['WiFi', 'AC', 'TV', 'Art Decor'],
        ),
        RoomModel(
          id: '6b',
          name: 'Haveli Suite',
          description: 'Traditional Haveli-style suite with courtyard access.',
          pricePerNight: 6200,
          maxGuests: 3,
          bedType: 'King',
          roomSize: 48,
          amenities: ['WiFi', 'AC', 'TV', 'Courtyard', 'Bathtub', 'Sitting Area'],
        ),
      ],
    ),
    HotelModel(
      id: '7',
      name: 'Seaside Luxury Resort',
      description:
          'An exclusive beachfront resort in Kerala offering Ayurvedic treatments, infinity pools, and private beach access. Experience God\'s Own Country with houseboat rides and backwater tours.',
      location: 'Kovalam, Kerala',
      address: 'Lighthouse Beach, Kovalam 695527',
      imageUrl: 'seaside',
      gallery: ['seaside_1', 'seaside_2', 'seaside_3'],
      rating: 4.7,
      reviewCount: 789,
      pricePerNight: 9500,
      category: 'Luxury',
      amenities: ['WiFi', 'Pool', 'Spa', 'Ayurveda', 'Restaurant', 'Beach Access', 'Bar'],
      isFeatured: true,
      rooms: [
        RoomModel(
          id: '7a',
          name: 'Sea View Room',
          description: 'Elegant room with panoramic views of the Arabian Sea.',
          pricePerNight: 9500,
          maxGuests: 2,
          bedType: 'King',
          roomSize: 38,
          amenities: ['WiFi', 'AC', 'TV', 'Mini Bar', 'Sea View', 'Balcony'],
        ),
        RoomModel(
          id: '7b',
          name: 'Beach Villa',
          description: 'Private villa with direct beach access and plunge pool.',
          pricePerNight: 18000,
          maxGuests: 4,
          bedType: 'King',
          roomSize: 75,
          amenities: ['WiFi', 'AC', 'TV', 'Plunge Pool', 'Private Beach', 'Outdoor Shower'],
        ),
      ],
    ),
    HotelModel(
      id: '8',
      name: 'City Central Budget',
      description:
          'Clean and affordable hotel in the heart of Delhi. Walking distance to major attractions, metro stations, and markets. Perfect for short stays and travelers on a budget.',
      location: 'New Delhi',
      address: 'Connaught Place, New Delhi 110001',
      imageUrl: 'city_central',
      gallery: ['city_central_1', 'city_central_2'],
      rating: 3.9,
      reviewCount: 2341,
      pricePerNight: 1800,
      category: 'Budget',
      amenities: ['WiFi', 'Restaurant', 'Parking', 'Laundry', 'AC'],
      rooms: [
        RoomModel(
          id: '8a',
          name: 'Standard Room',
          description: 'Clean and comfortable room with all basic amenities.',
          pricePerNight: 1800,
          maxGuests: 2,
          bedType: 'Double',
          roomSize: 20,
          amenities: ['WiFi', 'AC', 'TV'],
        ),
        RoomModel(
          id: '8b',
          name: 'Family Room',
          description: 'Spacious room suitable for families with extra bed.',
          pricePerNight: 2800,
          maxGuests: 4,
          bedType: 'Double + Single',
          roomSize: 30,
          amenities: ['WiFi', 'AC', 'TV', 'Extra Bed'],
        ),
      ],
    ),
  ];

  static List<HotelModel> getAllHotels() => _hotels;

  static List<HotelModel> getFeaturedHotels() =>
      _hotels.where((h) => h.isFeatured).toList();

  static List<HotelModel> getHotelsByCategory(String category) {
    if (category == 'All') return _hotels;
    return _hotels.where((h) => h.category == category).toList();
  }

  static HotelModel? getHotelById(String id) {
    try {
      return _hotels.firstWhere((h) => h.id == id);
    } catch (_) {
      return null;
    }
  }

  static List<HotelModel> searchHotels(String query) {
    final lowerQuery = query.toLowerCase();
    return _hotels.where((h) {
      return h.name.toLowerCase().contains(lowerQuery) ||
          h.location.toLowerCase().contains(lowerQuery) ||
          h.category.toLowerCase().contains(lowerQuery);
    }).toList();
  }
}

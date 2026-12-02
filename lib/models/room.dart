import 'package:material_ui/material_ui.dart';

/// What one hotel room looks like as data.
class Room {
  final String id;
  final String name;
  final String type; // Standard, Deluxe or Suite
  final String shortDescription;
  final String description;
  final String imageUrl;
  final int price; // RM per night
  final double rating;
  final String size;
  final String bedType;
  final int maxGuests;
  final String view;
  final List<String> facilities; // Wi-Fi, Breakfast, Parking, Swimming Pool
  final List<String> amenities; // things inside the room

  const Room({
    required this.id,
    required this.name,
    required this.type,
    required this.shortDescription,
    required this.description,
    required this.imageUrl,
    required this.price,
    required this.rating,
    required this.size,
    required this.bedType,
    required this.maxGuests,
    required this.view,
    required this.facilities,
    required this.amenities,
  });
}

/// The four extra facilities the user can tick on the Room List page.
const List<String> allFacilities = [
  'Wi-Fi',
  'Breakfast',
  'Parking',
  'Swimming Pool',
];

/// Icon for each facility.
const Map<String, IconData> facilityIcons = {
  'Wi-Fi': Icons.wifi,
  'Breakfast': Icons.free_breakfast,
  'Parking': Icons.local_parking,
  'Swimming Pool': Icons.pool,
};

/// The room types for the Radio Buttons.
const List<String> roomTypes = ['All', 'Standard', 'Deluxe', 'Suite'];

/// Sample rooms (fake data, because the lab is UI only).
const List<Room> hotelRooms = [
  Room(
    id: 'r1',
    name: 'Standard Queen Room',
    type: 'Standard',
    shortDescription: 'Cosy room with a queen bed, perfect for short city trips.',
    description:
        'A comfortable and quiet room with modern Bornean touches. Great for solo travellers or couples who want a simple, relaxing stay close to the Kuching Waterfront.',
    imageUrl:
        'https://images.unsplash.com/photo-1631049307264-da0ec9d70304?w=900',
    price: 180,
    rating: 4.3,
    size: '22 m²',
    bedType: '1 Queen bed',
    maxGuests: 2,
    view: 'City view',
    facilities: ['Wi-Fi', 'Parking'],
    amenities: ['Air-conditioning', 'Smart TV', 'Rain shower', 'Work desk'],
  ),
  Room(
    id: 'r2',
    name: 'Superior Twin Room',
    type: 'Standard',
    shortDescription: 'Two single beds and daily breakfast for friends or family.',
    description:
        'A bright twin room with two single beds, ideal for friends or colleagues travelling together. Daily breakfast for two is included at our Rainforest Café.',
    imageUrl:
        'https://images.unsplash.com/photo-1590490360182-c33d57733427?w=900',
    price: 220,
    rating: 4.4,
    size: '26 m²',
    bedType: '2 Single beds',
    maxGuests: 2,
    view: 'Garden view',
    facilities: ['Wi-Fi', 'Breakfast', 'Parking'],
    amenities: ['Air-conditioning', 'Smart TV', 'Kettle', 'Safe box'],
  ),
  Room(
    id: 'r3',
    name: 'Deluxe King Room',
    type: 'Deluxe',
    shortDescription: 'Spacious king room with pool access and city skyline views.',
    description:
        'Our most popular room. A spacious king room with floor-to-ceiling windows, a cosy reading corner and free access to the rooftop infinity pool.',
    imageUrl:
        'https://images.unsplash.com/photo-1611892440504-42a792e24d32?w=900',
    price: 320,
    rating: 4.7,
    size: '32 m²',
    bedType: '1 King bed',
    maxGuests: 3,
    view: 'City skyline view',
    facilities: ['Wi-Fi', 'Breakfast', 'Parking', 'Swimming Pool'],
    amenities: ['Mini bar', 'Smart TV', 'Bathtub', 'Coffee machine'],
  ),
  Room(
    id: 'r4',
    name: 'Deluxe River View',
    type: 'Deluxe',
    shortDescription: 'Wake up to the Sarawak River from your private balcony.',
    description:
        'Enjoy sunrise over the Sarawak River from your own balcony. This deluxe room comes with breakfast, pool access and an evening turndown service.',
    imageUrl:
        'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=900',
    price: 380,
    rating: 4.8,
    size: '35 m²',
    bedType: '1 King bed',
    maxGuests: 3,
    view: 'River view with balcony',
    facilities: ['Wi-Fi', 'Breakfast', 'Swimming Pool'],
    amenities: ['Private balcony', 'Mini bar', 'Bathtub', 'Bathrobes'],
  ),
  Room(
    id: 'r5',
    name: 'Executive Suite',
    type: 'Suite',
    shortDescription: 'Separate living area and lounge access for longer stays.',
    description:
        'A suite with a separate living room, dining table and executive lounge access with evening snacks. Perfect for business trips or longer family stays.',
    imageUrl:
        'https://images.unsplash.com/photo-1578683010236-d716f9a3f461?w=900',
    price: 650,
    rating: 4.9,
    size: '55 m²',
    bedType: '1 King bed + sofa bed',
    maxGuests: 4,
    view: 'River & city view',
    facilities: ['Wi-Fi', 'Breakfast', 'Parking', 'Swimming Pool'],
    amenities: ['Living room', 'Lounge access', 'Nespresso machine', 'Jacuzzi'],
  ),
  Room(
    id: 'r6',
    name: 'Presidential Suite',
    type: 'Suite',
    shortDescription: 'Top-floor luxury with panoramic views and butler service.',
    description:
        'The ultimate Borneo Grand experience: a top-floor suite with panoramic river views, a private dining room and 24-hour butler service.',
    imageUrl:
        'https://images.unsplash.com/photo-1591088398332-8a7791972843?w=900',
    price: 980,
    rating: 5.0,
    size: '110 m²',
    bedType: '1 Super King bed',
    maxGuests: 4,
    view: 'Panoramic river view',
    facilities: ['Wi-Fi', 'Breakfast', 'Parking', 'Swimming Pool'],
    amenities: ['Butler service', 'Private dining', 'Jacuzzi', 'Walk-in wardrobe'],
  ),
];

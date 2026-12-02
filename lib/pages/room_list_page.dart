import 'package:material_ui/material_ui.dart';

import '../models/room.dart';
import '../theme.dart';
import '../widgets/hotel_image.dart';

/// PAGE 4: Room List Page
/// Uses SLIDER (price), CHECKBOX (facilities), RADIO BUTTON (room type)
/// and EXPANSION PANEL (more room details).
class RoomListPage extends StatefulWidget {
  static const String routeName = '/rooms';

  const RoomListPage({super.key});

  @override
  State<RoomListPage> createState() => _RoomListPageState();
}

class _RoomListPageState extends State<RoomListPage> {
  // SLIDER value: the highest price the user wants to pay per night.
  double _maxPrice = 1000;

  // RADIO BUTTON value: which room type is selected.
  String _selectedType = 'All';

  // CHECKBOX values: which facilities are ticked.
  final Map<String, bool> _selectedFacilities = {
    for (final facility in allFacilities) facility: false,
  };

  // EXPANSION PANEL: ids of rooms whose details panel is open.
  final Set<String> _expandedRooms = {};

  /// Rooms that match all the filters.
  List<Room> get _filteredRooms {
    final wanted = _selectedFacilities.entries
        .where((entry) => entry.value)
        .map((entry) => entry.key)
        .toList();

    return hotelRooms.where((room) {
      final priceOk = room.price <= _maxPrice;
      final typeOk = _selectedType == 'All' || room.type == _selectedType;
      final facilitiesOk = wanted.every(room.facilities.contains);
      return priceOk && typeOk && facilitiesOk;
    }).toList();
  }

  void _resetFilters() {
    setState(() {
      _maxPrice = 1000;
      _selectedType = 'All';
      _selectedFacilities.updateAll((key, value) => false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final rooms = _filteredRooms;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Available Rooms',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildFilterCard(),
                  const SizedBox(height: 20),
                  Text(
                    '${rooms.length} room${rooms.length == 1 ? '' : 's'} found',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (rooms.isEmpty) _buildEmptyState(),
                  ...rooms.map(_buildRoomCard),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ================= FILTERS =================
  Widget _buildFilterCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(12),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.tune, color: AppColors.primary),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Filter Rooms',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
              ),
              TextButton(onPressed: _resetFilters, child: const Text('Reset')),
            ],
          ),
          const Divider(),

          // ---------- SLIDER ----------
          Row(
            children: [
              const Expanded(child: _FilterLabel('Price per night')),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.soft,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Up to RM ${_maxPrice.round()}',
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          Slider(
            value: _maxPrice,
            min: 100,
            max: 1000,
            divisions: 18, // steps of RM 50
            label: 'RM ${_maxPrice.round()}',
            activeColor: AppColors.primary,
            inactiveColor: AppColors.soft,
            onChanged: (value) => setState(() => _maxPrice = value),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('RM 100', style: TextStyle(color: AppColors.textMuted)),
                Text('RM 1000', style: TextStyle(color: AppColors.textMuted)),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // ---------- RADIO BUTTONS ----------
          const _FilterLabel('Room type'),
          const SizedBox(height: 4),
          Wrap(
            spacing: 4,
            children: roomTypes.map((type) {
              return InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () => setState(() => _selectedType = type),
                child: Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Radio<String>(
                        value: type,
                        groupValue: _selectedType,
                        activeColor: AppColors.primary,
                        onChanged: (value) {
                          if (value != null) {
                            setState(() => _selectedType = value);
                          }
                        },
                      ),
                      Text(type),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),

          // ---------- CHECKBOXES ----------
          const _FilterLabel('Additional facilities'),
          const SizedBox(height: 4),
          Wrap(
            spacing: 4,
            children: allFacilities.map((facility) {
              final checked = _selectedFacilities[facility] ?? false;
              return InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () =>
                    setState(() => _selectedFacilities[facility] = !checked),
                child: Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Checkbox(
                        value: checked,
                        activeColor: AppColors.primary,
                        onChanged: (value) => setState(
                          () => _selectedFacilities[facility] = value ?? false,
                        ),
                      ),
                      Icon(facilityIcons[facility],
                          size: 18, color: AppColors.primary),
                      const SizedBox(width: 4),
                      Text(facility),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          const Icon(Icons.search_off, size: 48, color: AppColors.textMuted),
          const SizedBox(height: 8),
          const Text(
            'No rooms match your filters',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          TextButton(
              onPressed: _resetFilters, child: const Text('Reset filters')),
        ],
      ),
    );
  }

  // ================= ROOM CARD =================
  Widget _buildRoomCard(Room room) {
    final isExpanded = _expandedRooms.contains(room.id);

    return Card(
      margin: const EdgeInsets.only(bottom: 18),
      color: Colors.white,
      elevation: 3,
      shadowColor: Colors.black26,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Room image + type + rating
          Stack(
            children: [
              HotelImage(url: room.imageUrl, height: 200, width: double.infinity),
              Positioned(
                top: 12,
                left: 12,
                child: _Badge(
                  text: room.type,
                  background: AppColors.accent,
                  textColor: Colors.white,
                ),
              ),
              Positioned(
                top: 12,
                right: 12,
                child: _Badge(
                  text: '★ ${room.rating}',
                  background: Colors.white,
                  textColor: AppColors.textDark,
                ),
              ),
            ],
          ),

          // Name, price, description, facilities
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        room.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'RM ${room.price}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                        const Text(
                          'per night',
                          style: TextStyle(
                              fontSize: 12, color: AppColors.textMuted),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  room.shortDescription,
                  style: const TextStyle(color: AppColors.textMuted),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: room.facilities
                      .map((f) => _FacilityChip(label: f))
                      .toList(),
                ),
              ],
            ),
          ),

          // ---------- EXPANSION PANEL ----------
          ExpansionPanelList(
            elevation: 0,
            expandedHeaderPadding: EdgeInsets.zero,
            expansionCallback: (panelIndex, _) {
              setState(() {
                if (isExpanded) {
                  _expandedRooms.remove(room.id);
                } else {
                  _expandedRooms.add(room.id);
                }
              });
            },
            children: [
              ExpansionPanel(
                canTapOnHeader: true,
                isExpanded: isExpanded,
                backgroundColor: const Color(0xFFF8FAFA),
                headerBuilder: (context, expanded) {
                  return const ListTile(
                    leading: Icon(Icons.info_outline, color: AppColors.primary),
                    title: Text(
                      'Room details & facilities',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  );
                },
                body: _buildRoomDetails(room),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                          '${room.name} selected (booking is UI only).'),
                    ),
                  );
                },
                icon: const Icon(Icons.event_available),
                label: const Text('Book Now'),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// What shows inside the expansion panel when it is opened.
  Widget _buildRoomDetails(Room room) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            room.description,
            style: const TextStyle(color: AppColors.textMuted, height: 1.5),
          ),
          const SizedBox(height: 12),
          _DetailRow(icon: Icons.square_foot, label: 'Room size', value: room.size),
          _DetailRow(icon: Icons.king_bed, label: 'Bed', value: room.bedType),
          _DetailRow(
            icon: Icons.people_outline,
            label: 'Max guests',
            value: '${room.maxGuests} guests',
          ),
          _DetailRow(icon: Icons.landscape, label: 'View', value: room.view),
          const SizedBox(height: 12),
          const Text(
            'In-room amenities',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: room.amenities
                .map(
                  (amenity) => Chip(
                    avatar: const Icon(Icons.check_circle,
                        size: 16, color: AppColors.primary),
                    label: Text(amenity),
                    backgroundColor: Colors.white,
                    side: const BorderSide(color: AppColors.border),
                    visualDensity: VisualDensity.compact,
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 12),
          const Row(
            children: [
              Icon(Icons.verified_outlined, color: Colors.green, size: 18),
              SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Free cancellation up to 48 hours before check-in',
                  style: TextStyle(color: Colors.green),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ================= Small helper widgets =================

class _FilterLabel extends StatelessWidget {
  final String text;
  const _FilterLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontWeight: FontWeight.w600,
        color: AppColors.textDark,
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String text;
  final Color background;
  final Color textColor;

  const _Badge({
    required this.text,
    required this.background,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }
}

class _FacilityChip extends StatelessWidget {
  final String label;
  const _FacilityChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.soft,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(facilityIcons[label], size: 16, color: AppColors.primary),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: AppColors.primary),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.primary),
          const SizedBox(width: 8),
          SizedBox(
            width: 90,
            child: Text(label,
                style: const TextStyle(color: AppColors.textMuted)),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

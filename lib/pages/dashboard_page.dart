import 'package:material_ui/material_ui.dart';

import '../models/room.dart';
import '../theme.dart';
import '../widgets/hotel_image.dart';
import 'login_page.dart';
import 'room_list_page.dart';

/// PAGE 3: Dashboard Page
/// Greeting, hotel banner + info, navigation, and check-in / check-out
/// selection using the DATE PICKER.
class DashboardPage extends StatefulWidget {
  static const String routeName = '/dashboard';

  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  static const String bannerImage =
      'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?w=1200';

  DateTime? _checkIn;
  DateTime? _checkOut;
  int _guests = 2;

  String get _greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning,';
    if (hour < 18) return 'Good afternoon,';
    return 'Good evening,';
  }

  int get _nights {
    if (_checkIn == null || _checkOut == null) return 0;
    return _checkOut!.difference(_checkIn!).inDays;
  }

  // ---------- DATE PICKER ----------
  Future<void> _pickDate({required bool isCheckIn}) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    // Check-out must be at least 1 day after check-in.
    final firstDate = isCheckIn
        ? today
        : (_checkIn ?? today).add(const Duration(days: 1));
    DateTime initialDate = isCheckIn ? (_checkIn ?? today) : (_checkOut ?? firstDate);
    if (initialDate.isBefore(firstDate)) initialDate = firstDate;

    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: today.add(const Duration(days: 730)),
      helpText: isCheckIn ? 'Select check-in date' : 'Select check-out date',
    );

    if (picked == null) return; // user pressed Cancel

    setState(() {
      if (isCheckIn) {
        _checkIn = picked;
        // If check-out is now before check-in, move it to the next day.
        if (_checkOut != null && !_checkOut!.isAfter(picked)) {
          _checkOut = picked.add(const Duration(days: 1));
        }
      } else {
        _checkOut = picked;
      }
    });
  }

  void _showComingSoon(String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$feature page is coming soon!')),
    );
  }

  void _goToRooms() => Navigator.pushNamed(context, RoomListPage.routeName);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 900),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildGreeting(),
                    const SizedBox(height: 20),
                    _buildBanner(),
                    const SizedBox(height: 20),
                    _buildBookingCard(),
                    const SizedBox(height: 24),
                    const _SectionTitle('Explore the Hotel'),
                    const SizedBox(height: 12),
                    _buildQuickNav(),
                    const SizedBox(height: 24),
                    const _SectionTitle('About Borneo Grand'),
                    const SizedBox(height: 12),
                    _buildAboutCard(),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        const Expanded(child: _SectionTitle('Popular Rooms')),
                        TextButton(
                          onPressed: _goToRooms,
                          child: const Text('See all'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    _buildPopularRooms(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textMuted,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          if (index == 1) _goToRooms();
          if (index == 2) _showComingSoon('My Bookings');
          if (index == 3) {
            Navigator.pushReplacementNamed(context, LoginPage.routeName);
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.hotel), label: 'Rooms'),
          BottomNavigationBarItem(
              icon: Icon(Icons.calendar_today), label: 'Bookings'),
          BottomNavigationBarItem(icon: Icon(Icons.logout), label: 'Logout'),
        ],
      ),
    );
  }

  // ---------- 1. Welcome message ----------
  Widget _buildGreeting() {
    return Row(
      children: [
        const CircleAvatar(
          radius: 26,
          backgroundColor: AppColors.primary,
          child: Icon(Icons.person, color: Colors.white, size: 28),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(_greeting,
                  style: const TextStyle(color: AppColors.textMuted)),
              const Text(
                'Welcome back! 👋',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
            ],
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
          ),
          child: IconButton(
            icon: const Icon(Icons.notifications_none,
                color: AppColors.primary),
            onPressed: () => _showComingSoon('Notifications'),
          ),
        ),
      ],
    );
  }

  // ---------- 2. Hotel banner ----------
  Widget _buildBanner() {
    return SizedBox(
      height: 220,
      width: double.infinity,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          fit: StackFit.expand,
          children: [
            const HotelImage(url: bannerImage),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    AppColors.primaryDark.withAlpha(220),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 14,
              right: 14,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.star_rounded, color: AppColors.accent, size: 18),
                    SizedBox(width: 4),
                    Text('4.8',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
            const Positioned(
              left: 18,
              right: 18,
              bottom: 18,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Borneo Grand Hotel',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.location_on,
                          color: AppColors.accent, size: 16),
                      SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          'Kuching Waterfront, Sarawak, Malaysia',
                          style: TextStyle(color: Colors.white70),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------- 3. Booking card with DATE PICKER ----------
  Widget _buildBookingCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: _whiteBox(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Plan Your Stay',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _DateTile(
                  label: 'Check-in',
                  date: _checkIn,
                  onTap: () => _pickDate(isCheckIn: true),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _DateTile(
                  label: 'Check-out',
                  date: _checkOut,
                  onTap: () => _pickDate(isCheckIn: false),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              const Icon(Icons.nights_stay, color: AppColors.primary, size: 20),
              const SizedBox(width: 6),
              Text(
                _nights > 0
                    ? '$_nights night${_nights > 1 ? 's' : ''}'
                    : 'Choose your dates',
                style: const TextStyle(color: AppColors.textMuted),
              ),
              const Spacer(),
              const Icon(Icons.group, color: AppColors.primary, size: 20),
              const SizedBox(width: 6),
              _RoundButton(
                icon: Icons.remove,
                onTap: () {
                  if (_guests > 1) setState(() => _guests--);
                },
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  '$_guests',
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              _RoundButton(
                icon: Icons.add,
                onTap: () {
                  if (_guests < 6) setState(() => _guests++);
                },
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _goToRooms,
              icon: const Icon(Icons.search),
              label: const Text('Check Available Rooms'),
            ),
          ),
        ],
      ),
    );
  }

  // ---------- 4. Navigation options ----------
  Widget _buildQuickNav() {
    return Row(
      children: [
        Expanded(
          child: _QuickNavItem(
              icon: Icons.hotel, label: 'Rooms', onTap: _goToRooms),
        ),
        Expanded(
          child: _QuickNavItem(
            icon: Icons.restaurant,
            label: 'Dining',
            onTap: () => _showComingSoon('Dining'),
          ),
        ),
        Expanded(
          child: _QuickNavItem(
            icon: Icons.spa,
            label: 'Spa',
            onTap: () => _showComingSoon('Spa'),
          ),
        ),
        Expanded(
          child: _QuickNavItem(
            icon: Icons.pool,
            label: 'Pool',
            onTap: () => _showComingSoon('Pool'),
          ),
        ),
      ],
    );
  }

  // ---------- 5. Hotel information ----------
  Widget _buildAboutCard() {
    const amenities = <MapEntry<IconData, String>>[
      MapEntry(Icons.wifi, 'Free Wi-Fi'),
      MapEntry(Icons.pool, 'Infinity Pool'),
      MapEntry(Icons.restaurant, 'Restaurant'),
      MapEntry(Icons.fitness_center, 'Gym'),
      MapEntry(Icons.local_parking, 'Parking'),
      MapEntry(Icons.airport_shuttle, 'Airport Shuttle'),
    ];

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: _whiteBox(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'A 5-star riverside hotel in the heart of Kuching, just a short '
            'walk from the Waterfront, Main Bazaar and Carpenter Street. '
            'Enjoy local Sarawakian cuisine, a rooftop infinity pool and '
            'warm Bornean hospitality.',
            style: TextStyle(color: AppColors.textMuted, height: 1.5),
          ),
          const SizedBox(height: 14),
          const Wrap(
            spacing: 16,
            runSpacing: 8,
            children: [
              _InfoItem(icon: Icons.access_time, text: 'Check-in 3:00 PM'),
              _InfoItem(icon: Icons.logout, text: 'Check-out 12:00 PM'),
            ],
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: amenities
                .map(
                  (item) => Chip(
                    avatar: Icon(item.key, size: 16, color: AppColors.primary),
                    label: Text(item.value),
                    backgroundColor: AppColors.soft,
                    side: BorderSide.none,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }

  // ---------- 6. Popular rooms (horizontal list) ----------
  Widget _buildPopularRooms() {
    final popular = hotelRooms.take(4).toList();
    return SizedBox(
      height: 210,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: popular.length,
        separatorBuilder: (context, index) => const SizedBox(width: 14),
        itemBuilder: (context, index) {
          final room = popular[index];
          return InkWell(
            onTap: _goToRooms,
            borderRadius: BorderRadius.circular(20),
            child: Container(
              width: 220,
              decoration: _whiteBox(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HotelImage(
                    url: room.imageUrl,
                    height: 125,
                    width: 220,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          room.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.textDark,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            Text(
                              'RM ${room.price}',
                              style: const TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Text(' /night',
                                style: TextStyle(
                                    color: AppColors.textMuted, fontSize: 12)),
                            const Spacer(),
                            const Icon(Icons.star_rounded,
                                color: AppColors.accent, size: 16),
                            Text('${room.rating}',
                                style: const TextStyle(fontSize: 12)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  BoxDecoration _whiteBox() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withAlpha(12),
          blurRadius: 16,
          offset: const Offset(0, 6),
        ),
      ],
    );
  }
}

// ================= Small helper widgets =================

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: AppColors.textDark,
      ),
    );
  }
}

/// A tappable box that shows the chosen date (or "Select date").
class _DateTile extends StatelessWidget {
  final String label;
  final DateTime? date;
  final VoidCallback onTap;

  const _DateTile({required this.label, required this.date, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.soft,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            const Icon(Icons.calendar_today, color: AppColors.primary, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label,
                      style: const TextStyle(
                          color: AppColors.textMuted, fontSize: 12)),
                  const SizedBox(height: 2),
                  Text(
                    date == null ? 'Select date' : formatDate(date!),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppColors.textDark,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickNavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickNavItem(
      {required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Column(
          children: [
            Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.border),
              ),
              child: Icon(icon, color: AppColors.primary, size: 26),
            ),
            const SizedBox(height: 8),
            Text(label,
                style: const TextStyle(
                    fontWeight: FontWeight.w500, color: AppColors.textDark)),
          ],
        ),
      ),
    );
  }
}

class _RoundButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _RoundButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      customBorder: const CircleBorder(),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.primary),
        ),
        child: Icon(icon, size: 16, color: AppColors.primary),
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoItem({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: AppColors.primary),
        const SizedBox(width: 4),
        Text(text,
            style: const TextStyle(fontSize: 13, color: AppColors.textDark)),
      ],
    );
  }
}

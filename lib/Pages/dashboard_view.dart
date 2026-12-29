import 'package:material_ui/material_ui.dart';
import '../core/constants/app_colors.dart';
import '../views/discovery/discovery_screen.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: _selectedPage(),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedTab,
        onTap: (index) => setState(() => selectedTab = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: const Color(0xFF87918A),
        selectedFontSize: 12,
        unselectedFontSize: 12,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Explore'),
          BottomNavigationBarItem(
              icon: Icon(Icons.calendar_month_outlined), label: 'Bookings'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _selectedPage() {
    switch (selectedTab) {
      case 1:
        return const DiscoveryScreen();
      case 2:
        return const _BookingsTab();
      case 3:
        return const _ProfileTab();
      default:
        return _HomeTab(onExplore: () => setState(() => selectedTab = 1));
    }
  }
}

class _HomeTab extends StatelessWidget {
  const _HomeTab({required this.onExplore});

  final VoidCallback onExplore;

  static const services = [
    _ServiceSample(
      title: 'Event & Brand Photography',
      category: 'Photography',
      provider: 'Bikash Tamang',
      location: 'Baneswor, Kathmandu',
      price: 'From NPR 5,000',
      rating: '4.9',
      icon: Icons.camera_alt_outlined,
      tint: Color(0xFFE5EDF5),
    ),
    _ServiceSample(
      title: 'Full-Stack Web Development',
      category: 'Tech & Web',
      provider: 'Pooja Sharma',
      location: 'Kirtipur, Kathmandu',
      price: 'From NPR 8,000',
      rating: '4.8',
      icon: Icons.laptop_mac_outlined,
      tint: Color(0xFFEAF3ED),
    ),
    _ServiceSample(
      title: 'Math Tutoring for SEE',
      category: 'Tutoring',
      provider: 'Nisha Karki',
      location: 'Lalitpur',
      price: 'From NPR 800',
      rating: '5.0',
      icon: Icons.menu_book_outlined,
      tint: Color(0xFFFFF2DF),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 20),
      children: [
        Row(
          children: [
            Container(
              width: 42,
              height: 42,
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: const Color(0xFFEAF3ED),
                borderRadius: BorderRadius.circular(13),
              ),
              child: Image.asset('assets/images/skilllink_logo.png'),
            ),
            const SizedBox(width: 10),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('SkillLink',
                      style:
                          TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                  Text('Kathmandu, Nepal',
                      style: TextStyle(fontSize: 12, color: Color(0xFF68736B))),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              decoration: BoxDecoration(
                color: const Color(0xFFEAF3ED),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                '142 active peers',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 22),
        const Text(
          'Find a skill nearby',
          style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 5),
        const Text(
          'Trusted local help, right around the corner.',
          style: TextStyle(color: Color(0xFF68736B)),
        ),
        const SizedBox(height: 16),
        TextField(
          readOnly: true,
          onTap: onExplore,
          decoration: const InputDecoration(
            hintText: 'Search services near you',
            prefixIcon: Icon(Icons.search),
            suffixIcon: Icon(Icons.tune),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 36,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: const [
              _CategoryChip(label: 'All', selected: true),
              _CategoryChip(label: 'Tech & Web'),
              _CategoryChip(label: 'Photography'),
              _CategoryChip(label: 'Tutoring'),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(13),
          decoration: BoxDecoration(
            color: const Color(0xFFEAF3ED),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Row(
            children: [
              Icon(Icons.verified_outlined, color: AppColors.primary),
              SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Campus & neighborhood verified',
                        style: TextStyle(
                            fontWeight: FontWeight.w600, fontSize: 13)),
                    SizedBox(height: 2),
                    Text('Meet trusted people across Kathmandu Valley.',
                        style:
                            TextStyle(fontSize: 11, color: Color(0xFF53645A))),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Popular near you',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text('Kathmandu Valley',
                style: TextStyle(fontSize: 11, color: Color(0xFF68736B))),
          ],
        ),
        const SizedBox(height: 12),
        ...services.map((service) => _ServiceCard(service: service)),
      ],
    );
  }
}

class _ServiceSample {
  const _ServiceSample({
    required this.title,
    required this.category,
    required this.provider,
    required this.location,
    required this.price,
    required this.rating,
    required this.icon,
    required this.tint,
  });

  final String title;
  final String category;
  final String provider;
  final String location;
  final String price;
  final String rating;
  final IconData icon;
  final Color tint;
}

class _ServiceCard extends StatelessWidget {
  const _ServiceCard({required this.service});

  final _ServiceSample service;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 116,
            width: double.infinity,
            color: service.tint,
            child: Stack(
              children: [
                Center(
                  child: Icon(service.icon, size: 46, color: AppColors.primary),
                ),
                Positioned(
                  top: 10,
                  left: 10,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(service.category,
                        style: const TextStyle(fontSize: 10)),
                  ),
                ),
                const Positioned(
                  top: 7,
                  right: 7,
                  child: CircleAvatar(
                    radius: 16,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.favorite_border,
                        size: 17, color: AppColors.slate),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(13, 11, 13, 13),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(service.provider,
                    style: const TextStyle(
                        fontSize: 12, fontWeight: FontWeight.w600)),
                const SizedBox(height: 5),
                Text(service.title,
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.bold)),
                const SizedBox(height: 5),
                Text(service.location,
                    style: const TextStyle(
                        fontSize: 12, color: Color(0xFF68736B))),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Icon(Icons.star, size: 15, color: Color(0xFFE4A72E)),
                    const SizedBox(width: 3),
                    Text(service.rating, style: const TextStyle(fontSize: 12)),
                    const Spacer(),
                    Text(service.price,
                        style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({required this.label, this.selected = false});

  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
      decoration: BoxDecoration(
        color: selected ? AppColors.primary : const Color(0xFFF3F5F3),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: selected ? Colors.white : AppColors.slate,
          fontSize: 11,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _BookingsTab extends StatelessWidget {
  const _BookingsTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: const [
        Text('My bookings',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        SizedBox(height: 5),
        Text('Keep track of the services you have requested.',
            style: TextStyle(color: Color(0xFF68736B))),
        SizedBox(height: 20),
        _BookingCard(
          title: 'Logo & brand identity design',
          provider: 'Aarav Shrestha',
          date: 'Nov 20, 2026',
          status: 'In progress',
          icon: Icons.palette_outlined,
        ),
        _BookingCard(
          title: 'SEE mathematics tutoring',
          provider: 'Nisha Karki',
          date: 'Dec 03, 2026',
          status: 'Upcoming',
          icon: Icons.menu_book_outlined,
        ),
        _BookingCard(
          title: 'Home electrical repair',
          provider: 'Suman Tamang',
          date: 'Nov 14, 2026',
          status: 'Completed',
          icon: Icons.electrical_services_outlined,
        ),
      ],
    );
  }
}

class _BookingCard extends StatelessWidget {
  const _BookingCard({
    required this.title,
    required this.provider,
    required this.date,
    required this.status,
    required this.icon,
  });

  final String title;
  final String provider;
  final String date;
  final String status;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: Color(0xFFE8ECE9)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFEAF3ED),
          child: Icon(icon, color: AppColors.primary),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text('$provider\n$date · $status'),
        isThreeLine: true,
      ),
    );
  }
}

class _ProfileTab extends StatelessWidget {
  const _ProfileTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('Your profile',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        const CircleAvatar(
          radius: 38,
          backgroundColor: Color(0xFFEAF3ED),
          child: Icon(Icons.person_outline, size: 40, color: AppColors.primary),
        ),
        const SizedBox(height: 10),
        const Text('SkillLink Member',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        const Text('Kathmandu Valley',
            textAlign: TextAlign.center,
            style: TextStyle(color: Color(0xFF68736B))),
        const SizedBox(height: 24),
        const _ProfileRow(
            icon: Icons.verified_user_outlined, label: 'Verification'),
        const _ProfileRow(icon: Icons.favorite_border, label: 'Saved services'),
        const _ProfileRow(icon: Icons.settings_outlined, label: 'Settings'),
        const _ProfileRow(icon: Icons.help_outline, label: 'Help & support'),
        const SizedBox(height: 18),
        OutlinedButton(
          onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Profile settings coming soon.')),
          ),
          child: const Text('Edit profile'),
        ),
      ],
    );
  }
}

class _ProfileRow extends StatelessWidget {
  const _ProfileRow({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: AppColors.primary),
      title: Text(label),
      trailing: const Icon(Icons.chevron_right),
    );
  }
}

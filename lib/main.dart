import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const StasiunMuhammadArifApp());
}

class StasiunMuhammadArifApp extends StatelessWidget {
  const StasiunMuhammadArifApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stasiun Muhammad Arif',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Arial',
        scaffoldBackgroundColor: AppColors.cream,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.navy,
          primary: AppColors.navy,
          secondary: AppColors.gold,
          surface: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.navy,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
          titleTextStyle: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}

class AppColors {
  static const navy = Color(0xFF0B1F3A);
  static const navySoft = Color(0xFF12355B);
  static const cream = Color(0xFFFFF7E8);
  static const gold = Color(0xFFFFC857);
  static const white = Color(0xFFFFFFFF);
  static const softGrey = Color(0xFF6B7280);
  static const green = Color(0xFF16A34A);
  static const red = Color(0xFFDC2626);
}

class TrainRoute {
  final String trainName;
  final String origin;
  final String destination;
  final String departTime;
  final String arriveTime;
  final String duration;
  final List<String> classes;
  final int basePrice;
  final bool isPromo;
  final bool isPopular;
  final String image;

  TrainRoute({
    required this.trainName,
    required this.origin,
    required this.destination,
    required this.departTime,
    required this.arriveTime,
    required this.duration,
    required this.classes,
    required this.basePrice,
    required this.isPromo,
    required this.isPopular,
    required this.image,
  });
}

class Booking {
  final String code;
  final TrainRoute route;
  final DateTime date;
  final String selectedClass;
  final int ticketCount;
  final String paymentMethod;
  final int totalPrice;

  Booking({
    required this.code,
    required this.route,
    required this.date,
    required this.selectedClass,
    required this.ticketCount,
    required this.paymentMethod,
    required this.totalPrice,
  });
}

final List<TrainRoute> dummyRoutes = [
  TrainRoute(
    trainName: 'Sulbar Express',
    origin: 'Stasiun Muhammad Arif',
    destination: 'Majene',
    departTime: '08:00',
    arriveTime: '09:40',
    duration: '1j 40m',
    classes: ['Ekonomi', 'Bisnis'],
    basePrice: 45000,
    isPromo: true,
    isPopular: true,
    image: 'assets/images/majene.png',
  ),
  TrainRoute(
    trainName: 'Mandar Rail',
    origin: 'Stasiun Muhammad Arif',
    destination: 'Polewali',
    departTime: '09:30',
    arriveTime: '11:10',
    duration: '1j 40m',
    classes: ['Ekonomi', 'Eksekutif'],
    basePrice: 55000,
    isPromo: false,
    isPopular: true,
    image: 'assets/images/polewali.png',
  ),
  TrainRoute(
    trainName: 'Mamuju Line',
    origin: 'Stasiun Muhammad Arif',
    destination: 'Mamuju',
    departTime: '10:15',
    arriveTime: '13:00',
    duration: '2j 45m',
    classes: ['Bisnis', 'Eksekutif'],
    basePrice: 80000,
    isPromo: true,
    isPopular: true,
    image: 'assets/images/mamuju.png',
  ),
  TrainRoute(
    trainName: 'Mamasa Valley Train',
    origin: 'Stasiun Muhammad Arif',
    destination: 'Mamasa',
    departTime: '12:00',
    arriveTime: '15:20',
    duration: '3j 20m',
    classes: ['Ekonomi', 'Bisnis'],
    basePrice: 70000,
    isPromo: false,
    isPopular: false,
    image: 'assets/images/mamasa.png',
  ),
  TrainRoute(
    trainName: 'Majene Connector',
    origin: 'Majene',
    destination: 'Polewali',
    departTime: '13:30',
    arriveTime: '15:00',
    duration: '1j 30m',
    classes: ['Ekonomi'],
    basePrice: 40000,
    isPromo: true,
    isPopular: false,
    image: 'assets/images/train.png',
  ),
  TrainRoute(
    trainName: 'Polewali Mamuju Rail',
    origin: 'Polewali',
    destination: 'Mamuju',
    departTime: '14:15',
    arriveTime: '16:45',
    duration: '2j 30m',
    classes: ['Bisnis', 'Eksekutif'],
    basePrice: 90000,
    isPromo: false,
    isPopular: true,
    image: 'assets/images/mamuju.png',
  ),
  TrainRoute(
    trainName: 'Pasangkayu Track',
    origin: 'Mamuju',
    destination: 'Pasangkayu',
    departTime: '15:00',
    arriveTime: '18:10',
    duration: '3j 10m',
    classes: ['Ekonomi', 'Bisnis'],
    basePrice: 95000,
    isPromo: true,
    isPopular: false,
    image: 'assets/images/pasangkayu.png',
  ),
  TrainRoute(
    trainName: 'Majene Mamasa Scenic',
    origin: 'Majene',
    destination: 'Mamasa',
    departTime: '07:45',
    arriveTime: '10:55',
    duration: '3j 10m',
    classes: ['Eksekutif'],
    basePrice: 110000,
    isPromo: false,
    isPopular: false,
    image: 'assets/images/mamasa.png',
  ),
  TrainRoute(
    trainName: 'Mamuju Tengah Rail',
    origin: 'Mamuju',
    destination: 'Mamuju Tengah',
    departTime: '16:00',
    arriveTime: '17:20',
    duration: '1j 20m',
    classes: ['Ekonomi', 'Bisnis'],
    basePrice: 50000,
    isPromo: true,
    isPopular: true,
    image: 'assets/images/mamuju.png',
  ),
  TrainRoute(
    trainName: 'Polewali Highland',
    origin: 'Polewali',
    destination: 'Mamasa',
    departTime: '11:20',
    arriveTime: '13:50',
    duration: '2j 30m',
    classes: ['Bisnis'],
    basePrice: 75000,
    isPromo: false,
    isPopular: false,
    image: 'assets/images/polewali.png',
  ),
];

String rupiah(int value) {
  return 'Rp ${value.toString().replaceAllMapped(
        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
        (match) => '${match[1]}.',
      )}';
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat(reverse: true);

    _scale = Tween<double>(begin: 0.92, end: 1.05).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MainPage()),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.navy,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: -80,
              right: -70,
              child: CircleAvatar(
                radius: 130,
                backgroundColor: AppColors.gold.withOpacity(0.15),
              ),
            ),
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ScaleTransition(
                    scale: _scale,
                    child: Container(
                      height: 120,
                      width: 120,
                      decoration: BoxDecoration(
                        color: AppColors.cream,
                        borderRadius: BorderRadius.circular(32),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.gold.withOpacity(0.35),
                            blurRadius: 30,
                            offset: const Offset(0, 12),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Image.asset(
                          'assets/images/train.png',
                          errorBuilder: (_, __, ___) {
                            return const Icon(
                              Icons.train_rounded,
                              size: 62,
                              color: AppColors.navy,
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),
                  const Text(
                    'Stasiun Muhammad Arif',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Aplikasi Tiket Kereta Sulawesi Barat',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.75),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            const Positioned(
              bottom: 24,
              left: 0,
              right: 0,
              child: Watermark(isDark: true),
            ),
          ],
        ),
      ),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int currentIndex = 0;
  final List<Booking> bookings = [];

  void addBooking(Booking booking) {
    setState(() {
      bookings.add(booking);
      currentIndex = 2;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(
        onExplore: () {
          setState(() {
            currentIndex = 1;
          });
        },
      ),
      RouteListPage(onBookingSuccess: addBooking),
      HistoryPage(bookings: bookings),
    ];

    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 18,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: (index) {
            setState(() {
              currentIndex = index;
            });
          },
          backgroundColor: Colors.white,
          selectedItemColor: AppColors.navy,
          unselectedItemColor: AppColors.softGrey,
          type: BottomNavigationBarType.fixed,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w800),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded),
              label: 'Beranda',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.train_rounded),
              label: 'Rute',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.receipt_long_rounded),
              label: 'Riwayat',
            ),
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final VoidCallback onExplore;

  const HomePage({super.key, required this.onExplore});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HeaderTitle(
                title: 'Stasiun Muhammad Arif',
                subtitle: 'Pesan tiket kereta wilayah Sulawesi Barat',
              ),
              const SizedBox(height: 18),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.navy, AppColors.navySoft],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.navy.withOpacity(0.25),
                      blurRadius: 28,
                      offset: const Offset(0, 14),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.confirmation_number_rounded,
                      color: AppColors.gold,
                      size: 38,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Booking tiket kereta jadi lebih mudah',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Pilih rute, tentukan jadwal, bayar di loket atau transfer, lalu dapatkan kode booking.',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.78),
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton.icon(
                      onPressed: onExplore,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.gold,
                        foregroundColor: AppColors.navy,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 13,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      icon: const Icon(Icons.search_rounded),
                      label: const Text(
                        'Cari Tiket Sekarang',
                        style: TextStyle(fontWeight: FontWeight.w900),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              const Text(
                'Fitur Utama',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: AppColors.navy,
                ),
              ),
              const SizedBox(height: 12),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.25,
                children: const [
                  FeatureCard(
                    icon: Icons.route_rounded,
                    title: 'Rute Sulbar',
                    desc: 'Rute dummy wilayah Sulawesi Barat.',
                  ),
                  FeatureCard(
                    icon: Icons.payment_rounded,
                    title: 'Pembayaran',
                    desc: 'Bayar di loket atau transfer.',
                  ),
                  FeatureCard(
                    icon: Icons.qr_code_rounded,
                    title: 'Kode Booking',
                    desc: 'Nomor tiket otomatis setelah sukses.',
                  ),
                  FeatureCard(
                    icon: Icons.history_rounded,
                    title: 'Riwayat',
                    desc: 'Daftar pemesanan tersimpan sementara.',
                  ),
                ],
              ),
              const SizedBox(height: 22),
              const Watermark(),
            ],
          ),
        ),
      ),
    );
  }
}

class RouteListPage extends StatefulWidget {
  final Function(Booking) onBookingSuccess;

  const RouteListPage({super.key, required this.onBookingSuccess});

  @override
  State<RouteListPage> createState() => _RouteListPageState();
}

class _RouteListPageState extends State<RouteListPage> {
  String selectedCategory = 'Semua';
  TrainRoute? selectedRoute;

  final List<String> categories = [
    'Semua',
    'Promo',
    'Ekonomi',
    'Bisnis',
    'Eksekutif',
    'Rute Populer',
  ];

  List<TrainRoute> get filteredRoutes {
    if (selectedCategory == 'Semua') return dummyRoutes;
    if (selectedCategory == 'Promo') {
      return dummyRoutes.where((route) => route.isPromo).toList();
    }
    if (selectedCategory == 'Rute Populer') {
      return dummyRoutes.where((route) => route.isPopular).toList();
    }
    return dummyRoutes
        .where((route) => route.classes.contains(selectedCategory))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final routes = filteredRoutes;
    selectedRoute ??= routes.isNotEmpty ? routes.first : null;

    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(18, 18, 18, 8),
              child: HeaderTitle(
                title: 'Daftar Rute Kereta',
                subtitle: 'Pilih kategori dan rute perjalanan',
              ),
            ),
            SizedBox(
              height: 52,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Row(
                  children: categories.map((category) {
                    final isActive = selectedCategory == category;
                    return Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: ChoiceChip(
                        label: Text(
                          category == 'Semua' ? '✓ Semua' : category,
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            color: isActive ? Colors.white : AppColors.navy,
                          ),
                        ),
                        selected: isActive,
                        onSelected: (_) {
                          setState(() {
                            selectedCategory = category;
                            final newRoutes = filteredRoutes;
                            selectedRoute =
                                newRoutes.isNotEmpty ? newRoutes.first : null;
                          });
                        },
                        selectedColor: AppColors.navy,
                        backgroundColor: Colors.white,
                        side: BorderSide(
                          color: isActive
                              ? AppColors.navy
                              : AppColors.navy.withOpacity(0.12),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(22),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth > 720;

                  if (isWide) {
                    return Row(
                      children: [
                        Expanded(
                          flex: 5,
                          child: RouteListSection(
                            routes: routes,
                            selectedRoute: selectedRoute,
                            onSelect: (route) {
                              setState(() {
                                selectedRoute = route;
                              });
                            },
                          ),
                        ),
                        Expanded(
                          flex: 4,
                          child: selectedRoute == null
                              ? const EmptyRouteView()
                              : SplitDetailPanel(
                                  route: selectedRoute!,
                                  onBookingSuccess: widget.onBookingSuccess,
                                ),
                        ),
                      ],
                    );
                  }

                  return RouteListSection(
                    routes: routes,
                    selectedRoute: selectedRoute,
                    onSelect: (route) {
                      setState(() {
                        selectedRoute = route;
                      });

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => TicketDetailPage(
                            route: route,
                            onBookingSuccess: widget.onBookingSuccess,
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RouteListSection extends StatelessWidget {
  final List<TrainRoute> routes;
  final TrainRoute? selectedRoute;
  final Function(TrainRoute) onSelect;

  const RouteListSection({
    super.key,
    required this.routes,
    required this.selectedRoute,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    if (routes.isEmpty) {
      return const EmptyRouteView();
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 10, 18, 18),
      children: [
        ...routes.map(
          (route) => RouteCard(
            route: route,
            isSelected: selectedRoute == route,
            onTap: () => onSelect(route),
          ),
        ),
        const SizedBox(height: 8),
        const Watermark(),
      ],
    );
  }
}

class RouteCard extends StatelessWidget {
  final TrainRoute route;
  final bool isSelected;
  final VoidCallback onTap;

  const RouteCard({
    super.key,
    required this.route,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final promoPrice = route.isPromo ? (route.basePrice * 0.85).round() : route.basePrice;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isSelected ? AppColors.gold : Colors.transparent,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image.asset(
                route.image,
                height: 82,
                width: 82,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) {
                  return Container(
                    height: 82,
                    width: 82,
                    color: AppColors.navy.withOpacity(0.08),
                    child: const Icon(
                      Icons.train_rounded,
                      color: AppColors.navy,
                      size: 38,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    route.trainName,
                    style: const TextStyle(
                      color: AppColors.navy,
                      fontWeight: FontWeight.w900,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '${route.origin} → ${route.destination}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.softGrey,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.access_time_rounded,
                        size: 16,
                        color: AppColors.softGrey,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${route.departTime} - ${route.arriveTime}',
                        style: const TextStyle(
                          color: AppColors.softGrey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      if (route.isPromo)
                        const SmallBadge(
                          text: 'Promo',
                          color: AppColors.green,
                        ),
                      if (route.isPopular)
                        const SmallBadge(
                          text: 'Populer',
                          color: AppColors.gold,
                          textColor: AppColors.navy,
                        ),
                      SmallBadge(
                        text: route.classes.join(', '),
                        color: AppColors.navy,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  rupiah(promoPrice),
                  style: const TextStyle(
                    color: AppColors.navy,
                    fontWeight: FontWeight.w900,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  '/ tiket',
                  style: TextStyle(
                    color: AppColors.softGrey,
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 18),
                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 16,
                  color: AppColors.navy,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class TicketDetailPage extends StatelessWidget {
  final TrainRoute route;
  final Function(Booking) onBookingSuccess;

  const TicketDetailPage({
    super.key,
    required this.route,
    required this.onBookingSuccess,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(title: const Text('Detail Tiket')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [
              SplitDetailPanel(
                route: route,
                onBookingSuccess: onBookingSuccess,
              ),
              const SizedBox(height: 16),
              const Watermark(),
            ],
          ),
        ),
      ),
    );
  }
}

class SplitDetailPanel extends StatefulWidget {
  final TrainRoute route;
  final Function(Booking) onBookingSuccess;

  const SplitDetailPanel({
    super.key,
    required this.route,
    required this.onBookingSuccess,
  });

  @override
  State<SplitDetailPanel> createState() => _SplitDetailPanelState();
}

class _SplitDetailPanelState extends State<SplitDetailPanel> {
  late String selectedClass;
  DateTime selectedDate = DateTime.now().add(const Duration(days: 1));
  int ticketCount = 1;

  @override
  void initState() {
    super.initState();
    selectedClass = widget.route.classes.first;
  }

  @override
  void didUpdateWidget(covariant SplitDetailPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.route != widget.route) {
      selectedClass = widget.route.classes.first;
      ticketCount = 1;
      selectedDate = DateTime.now().add(const Duration(days: 1));
    }
  }

  int get classAdditionalPrice {
    if (selectedClass == 'Bisnis') return 25000;
    if (selectedClass == 'Eksekutif') return 50000;
    return 0;
  }

  int get ticketPrice {
    final promoPrice =
        widget.route.isPromo ? (widget.route.basePrice * 0.85).round() : widget.route.basePrice;
    return promoPrice + classAdditionalPrice;
  }

  int get totalPrice => ticketPrice * ticketCount;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(8, 10, 18, 18),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: Image.asset(
              widget.route.image,
              width: double.infinity,
              height: 170,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) {
                return Container(
                  height: 170,
                  width: double.infinity,
                  color: AppColors.navy.withOpacity(0.08),
                  child: const Icon(
                    Icons.train_rounded,
                    size: 70,
                    color: AppColors.navy,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          Text(
            widget.route.trainName,
            style: const TextStyle(
              color: AppColors.navy,
              fontSize: 22,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '${widget.route.origin} → ${widget.route.destination}',
            style: const TextStyle(
              color: AppColors.softGrey,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 16),
          TicketInfoBox(route: widget.route),
          const SizedBox(height: 18),
          const Text(
            'Pilih Kelas Kereta',
            style: TextStyle(
              color: AppColors.navy,
              fontWeight: FontWeight.w900,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            children: widget.route.classes.map((item) {
              final active = selectedClass == item;
              return ChoiceChip(
                label: Text(item),
                selected: active,
                onSelected: (_) {
                  setState(() {
                    selectedClass = item;
                  });
                },
                selectedColor: AppColors.navy,
                backgroundColor: AppColors.cream,
                labelStyle: TextStyle(
                  color: active ? Colors.white : AppColors.navy,
                  fontWeight: FontWeight.w800,
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 18),
          const Text(
            'Tanggal Keberangkatan',
            style: TextStyle(
              color: AppColors.navy,
              fontWeight: FontWeight.w900,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 10),
          InkWell(
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: selectedDate,
                firstDate: DateTime.now(),
                lastDate: DateTime.now().add(const Duration(days: 60)),
              );

              if (picked != null) {
                setState(() {
                  selectedDate = picked;
                });
              }
            },
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.cream,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  const Icon(Icons.calendar_month_rounded, color: AppColors.navy),
                  const SizedBox(width: 10),
                  Text(
                    '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      color: AppColors.navy,
                    ),
                  ),
                  const Spacer(),
                  const Icon(Icons.edit_calendar_rounded, color: AppColors.softGrey),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Jumlah Tiket',
            style: TextStyle(
              color: AppColors.navy,
              fontWeight: FontWeight.w900,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              QtyButton(
                icon: Icons.remove_rounded,
                onTap: () {
                  if (ticketCount > 1) {
                    setState(() {
                      ticketCount--;
                    });
                  }
                },
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Text(
                  '$ticketCount',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    color: AppColors.navy,
                  ),
                ),
              ),
              QtyButton(
                icon: Icons.add_rounded,
                onTap: () {
                  setState(() {
                    ticketCount++;
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 18),
          PriceSummary(
            ticketPrice: ticketPrice,
            ticketCount: ticketCount,
            totalPrice: totalPrice,
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PaymentPage(
                      route: widget.route,
                      date: selectedDate,
                      selectedClass: selectedClass,
                      ticketCount: ticketCount,
                      ticketPrice: ticketPrice,
                      totalPrice: totalPrice,
                      onBookingSuccess: widget.onBookingSuccess,
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.navy,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              icon: const Icon(Icons.payment_rounded),
              label: const Text(
                'Lanjut ke Pembayaran',
                style: TextStyle(fontWeight: FontWeight.w900),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PaymentPage extends StatefulWidget {
  final TrainRoute route;
  final DateTime date;
  final String selectedClass;
  final int ticketCount;
  final int ticketPrice;
  final int totalPrice;
  final Function(Booking) onBookingSuccess;

  const PaymentPage({
    super.key,
    required this.route,
    required this.date,
    required this.selectedClass,
    required this.ticketCount,
    required this.ticketPrice,
    required this.totalPrice,
    required this.onBookingSuccess,
  });

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  String paymentMethod = 'Bayar di loket stasiun';

  String generateBookingCode() {
    final random = Random();
    final number = 100000 + random.nextInt(899999);
    return 'SMA-$number';
  }

  void processPayment() {
    final booking = Booking(
      code: generateBookingCode(),
      route: widget.route,
      date: widget.date,
      selectedClass: widget.selectedClass,
      ticketCount: widget.ticketCount,
      paymentMethod: paymentMethod,
      totalPrice: widget.totalPrice,
    );

    widget.onBookingSuccess(booking);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => SuccessPage(booking: booking),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(title: const Text('Pembayaran')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HeaderTitle(
                title: 'Metode Pembayaran',
                subtitle: 'Pilih cara pembayaran tiket kereta',
              ),
              const SizedBox(height: 16),
              PaymentOption(
                title: 'Bayar di loket stasiun',
                subtitle: 'Bayar langsung saat sampai di Stasiun Muhammad Arif.',
                icon: Icons.storefront_rounded,
                active: paymentMethod == 'Bayar di loket stasiun',
                onTap: () {
                  setState(() {
                    paymentMethod = 'Bayar di loket stasiun';
                  });
                },
              ),
              PaymentOption(
                title: 'Transfer',
                subtitle: 'Transfer ke rekening resmi stasiun.',
                icon: Icons.account_balance_rounded,
                active: paymentMethod == 'Transfer',
                onTap: () {
                  setState(() {
                    paymentMethod = 'Transfer';
                  });
                },
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Ringkasan Pesanan',
                      style: TextStyle(
                        color: AppColors.navy,
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 14),
                    SummaryRow(label: 'Stasiun', value: 'Stasiun Muhammad Arif'),
                    SummaryRow(
                      label: 'Rute',
                      value: '${widget.route.origin} → ${widget.route.destination}',
                    ),
                    SummaryRow(
                      label: 'Jadwal',
                      value: '${widget.route.departTime} - ${widget.route.arriveTime}',
                    ),
                    SummaryRow(label: 'Kelas', value: widget.selectedClass),
                    SummaryRow(label: 'Jumlah Tiket', value: '${widget.ticketCount} tiket'),
                    SummaryRow(label: 'Harga / Tiket', value: rupiah(widget.ticketPrice)),
                    const Divider(height: 28),
                    SummaryRow(
                      label: 'Total Pembayaran',
                      value: rupiah(widget.totalPrice),
                      isBold: true,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: processPayment,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.navy,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  icon: const Icon(Icons.check_circle_rounded),
                  label: const Text(
                    'Bayar Sekarang',
                    style: TextStyle(fontWeight: FontWeight.w900),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              const Watermark(),
            ],
          ),
        ),
      ),
    );
  }
}

class SuccessPage extends StatelessWidget {
  final Booking booking;

  const SuccessPage({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: const Text('Booking Berhasil'),
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.07),
                      blurRadius: 22,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Container(
                      height: 92,
                      width: 92,
                      decoration: BoxDecoration(
                        color: AppColors.green.withOpacity(0.12),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check_circle_rounded,
                        color: AppColors.green,
                        size: 62,
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'Tiket Berhasil Dipesan',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.navy,
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Tiket Anda berhasil dipesan. Silakan datang ke Stasiun Muhammad Arif sesuai jadwal keberangkatan. Tunjukkan kode booking kepada petugas loket 😊',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.softGrey,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: AppColors.cream,
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(
                          color: AppColors.gold.withOpacity(0.5),
                        ),
                      ),
                      child: Column(
                        children: [
                          const Text(
                            'Kode Booking',
                            style: TextStyle(
                              color: AppColors.softGrey,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            booking.code,
                            style: const TextStyle(
                              color: AppColors.navy,
                              fontSize: 28,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    SummaryRow(
                      label: 'Kereta',
                      value: booking.route.trainName,
                    ),
                    SummaryRow(
                      label: 'Rute',
                      value: '${booking.route.origin} → ${booking.route.destination}',
                    ),
                    SummaryRow(
                      label: 'Jadwal',
                      value: '${booking.route.departTime} - ${booking.route.arriveTime}',
                    ),
                    SummaryRow(
                      label: 'Kelas',
                      value: booking.selectedClass,
                    ),
                    SummaryRow(
                      label: 'Jumlah',
                      value: '${booking.ticketCount} tiket',
                    ),
                    SummaryRow(
                      label: 'Pembayaran',
                      value: booking.paymentMethod,
                    ),
                    SummaryRow(
                      label: 'Total',
                      value: rupiah(booking.totalPrice),
                      isBold: true,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.popUntil(context, (route) => route.isFirst);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.navy,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  icon: const Icon(Icons.home_rounded),
                  label: const Text(
                    'Kembali ke Beranda',
                    style: TextStyle(fontWeight: FontWeight.w900),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              const Watermark(),
            ],
          ),
        ),
      ),
    );
  }
}

class HistoryPage extends StatelessWidget {
  final List<Booking> bookings;

  const HistoryPage({super.key, required this.bookings});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HeaderTitle(
                title: 'Riwayat Pemesanan',
                subtitle: 'Daftar tiket yang sudah dipesan',
              ),
              const SizedBox(height: 16),
              if (bookings.isEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(26),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(26),
                  ),
                  child: const Column(
                    children: [
                      Icon(
                        Icons.receipt_long_rounded,
                        size: 58,
                        color: AppColors.softGrey,
                      ),
                      SizedBox(height: 12),
                      Text(
                        'Belum ada riwayat pemesanan.',
                        style: TextStyle(
                          color: AppColors.navy,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Pesanan yang berhasil akan tampil di sini.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: AppColors.softGrey),
                      ),
                    ],
                  ),
                )
              else
                ...bookings.reversed.map(
                  (booking) => Container(
                    margin: const EdgeInsets.only(bottom: 14),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 16,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          booking.code,
                          style: const TextStyle(
                            color: AppColors.navy,
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${booking.route.origin} → ${booking.route.destination}',
                          style: const TextStyle(
                            color: AppColors.softGrey,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 12),
                        SummaryRow(
                          label: 'Kereta',
                          value: booking.route.trainName,
                        ),
                        SummaryRow(
                          label: 'Kelas',
                          value: booking.selectedClass,
                        ),
                        SummaryRow(
                          label: 'Jumlah',
                          value: '${booking.ticketCount} tiket',
                        ),
                        SummaryRow(
                          label: 'Total',
                          value: rupiah(booking.totalPrice),
                          isBold: true,
                        ),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 12),
              const Watermark(),
            ],
          ),
        ),
      ),
    );
  }
}

class HeaderTitle extends StatelessWidget {
  final String title;
  final String subtitle;

  const HeaderTitle({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 48,
          width: 48,
          decoration: BoxDecoration(
            color: AppColors.navy,
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Icon(
            Icons.train_rounded,
            color: AppColors.gold,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColors.navy,
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                subtitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColors.softGrey,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String desc;

  const FeatureCard({
    super.key,
    required this.icon,
    required this.title,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 14,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.navy, size: 30),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              color: AppColors.navy,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            desc,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.softGrey,
              fontSize: 12,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }
}

class TicketInfoBox extends StatelessWidget {
  final TrainRoute route;

  const TicketInfoBox({super.key, required this.route});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          SummaryRow(label: 'Nama Stasiun', value: 'Stasiun Muhammad Arif'),
          SummaryRow(label: 'Jam Berangkat', value: route.departTime),
          SummaryRow(label: 'Jam Tiba', value: route.arriveTime),
          SummaryRow(label: 'Durasi', value: route.duration),
          SummaryRow(label: 'Kelas Tersedia', value: route.classes.join(', ')),
        ],
      ),
    );
  }
}

class PriceSummary extends StatelessWidget {
  final int ticketPrice;
  final int ticketCount;
  final int totalPrice;

  const PriceSummary({
    super.key,
    required this.ticketPrice,
    required this.ticketCount,
    required this.totalPrice,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.navy,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        children: [
          SummaryRow(
            label: 'Harga Tiket',
            value: rupiah(ticketPrice),
            light: true,
          ),
          SummaryRow(
            label: 'Jumlah Tiket',
            value: '$ticketCount tiket',
            light: true,
          ),
          Divider(color: Colors.white.withOpacity(0.25)),
          SummaryRow(
            label: 'Total Pembayaran',
            value: rupiah(totalPrice),
            light: true,
            isBold: true,
          ),
        ],
      ),
    );
  }
}

class PaymentOption extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool active;
  final VoidCallback onTap;

  const PaymentOption({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: active ? AppColors.navy : Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: active ? AppColors.gold : Colors.transparent,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: active ? AppColors.gold : AppColors.navy,
              size: 34,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: active ? Colors.white : AppColors.navy,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: active
                          ? Colors.white.withOpacity(0.72)
                          : AppColors.softGrey,
                      fontSize: 12,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              active
                  ? Icons.radio_button_checked_rounded
                  : Icons.radio_button_off_rounded,
              color: active ? AppColors.gold : AppColors.softGrey,
            ),
          ],
        ),
      ),
    );
  }
}

class SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;
  final bool light;

  const SummaryRow({
    super.key,
    required this.label,
    required this.value,
    this.isBold = false,
    this.light = false,
  });

  @override
  Widget build(BuildContext context) {
    final labelColor = light ? Colors.white.withOpacity(0.7) : AppColors.softGrey;
    final valueColor = light ? Colors.white : AppColors.navy;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                color: labelColor,
                fontSize: 13,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: TextStyle(
                color: valueColor,
                fontWeight: isBold ? FontWeight.w900 : FontWeight.w700,
                fontSize: isBold ? 15 : 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class QtyButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const QtyButton({
    super.key,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        height: 42,
        width: 42,
        decoration: BoxDecoration(
          color: AppColors.navy,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Icon(icon, color: Colors.white),
      ),
    );
  }
}

class SmallBadge extends StatelessWidget {
  final String text;
  final Color color;
  final Color textColor;

  const SmallBadge({
    super.key,
    required this.text,
    required this.color,
    this.textColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(99),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: 10,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class EmptyRouteView extends StatelessWidget {
  const EmptyRouteView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Text(
          'Tidak ada rute untuk kategori ini.',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.softGrey,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class Watermark extends StatelessWidget {
  final bool isDark;

  const Watermark({super.key, this.isDark = false});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Created by Muhammad Arif',
        style: TextStyle(
          color: isDark
              ? Colors.white.withOpacity(0.45)
              : AppColors.softGrey.withOpacity(0.55),
          fontSize: 11,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}
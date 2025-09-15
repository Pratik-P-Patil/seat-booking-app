import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'book_seat_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? storedSeatNumber;
  int _bannerPage = 0;
  int _currentTab = 2; // default highlight on Home

  static const List<String> bannerImages = [
    'assets/images/thirdside.jpg',
    'assets/images/firstside.png',
    'assets/images/secondside.jpg',
  ];

  @override
  void initState() {
    super.initState();
    _loadStoredSeat();
  }

  Future<void> _loadStoredSeat() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      storedSeatNumber = prefs.getString('seatNumber') ?? '151';
    });
  }

  @override
  Widget build(BuildContext context) {
    const baseBgColor = Color(0xFFFFF5);
    const yellowBgColor = Color(0xFFF6E9FA);
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Container(
        color: baseBgColor,
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 380,
                  child: Stack(
                    children: [
                      PageView.builder(
                        itemCount: bannerImages.length,
                        onPageChanged: (index) => setState(() => _bannerPage = index),
                        itemBuilder: (context, index) {
                          return DecoratedBox(
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(bannerImages[index]),
                                fit: BoxFit.cover,
                              ),
                            ),
                          );
                        },
                      ),
                      Positioned(
                        bottom: 14,
                        left: 0,
                        right: 0,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            bannerImages.length,
                                (index) => Container(
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              width: 20,
                              height: 4,
                              decoration: BoxDecoration(
                                color: _bannerPage == index ? Colors.white : Colors.white54,
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(22),
                    topRight: Radius.circular(22),
                  ),
                  child: Container(
                    width: double.infinity,
                    clipBehavior: Clip.antiAlias,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/bg.jpeg'),
                        fit: BoxFit.cover,
                        alignment: Alignment.center,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.fromLTRB(20, 14, 20, 10),
                          child: Text(
                            "What's in store today?",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 200,
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            padding: const EdgeInsets.symmetric(horizontal: 30),
                            children: const [
                              InfoCard(
                                title: 'Share your feedback!',
                                content:
                                'We want to provide you with best mobile experience. Tell us what\'s working and what\'s not.',
                                buttonText: 'Share Feedback',
                              ),
                              SizedBox(width: 30),
                              InfoCard(
                                title: 'Pulse',
                                content: 'It looks like you have not shared thoughts via Pulse.',
                                buttonText: 'Take Action',
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],
                    ),
                  ),
                ),

                Container(
                  color: yellowBgColor,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.asset(
                                'assets/images/hellohybrid.png',
                                height: 28,
                                fit: BoxFit.contain,
                              ),
                            ),
                            TextButton(
                              onPressed: () {},
                              style: TextButton.styleFrom(
                                padding: EdgeInsets.zero,
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                minimumSize: Size.zero,
                                foregroundColor: const Color(0xFF8626C3),
                              ),
                              child: const Text(
                                'Know more',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF8626C3),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: GestureDetector(
                          onTap: () => _openSeatsBottomSheet(context, storedSeatNumber ?? '151'),
                          child: SeatsBookedBox(
                            screenHeight: screenHeight,
                            seatNumber: storedSeatNumber ?? '151',
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (_) => const BookSeatScreen()),
                                  );
                                },
                                child: Row(
                                  children: [
                                    Image.asset(
                                      'assets/images/bookseat.jpeg',
                                      width: 28,
                                      height: 28,
                                      fit: BoxFit.contain,
                                    ),
                                    const SizedBox(width: 10),
                                    const Text(
                                      'Book/View Seat',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Container(
                  width: double.infinity,
                  color: const Color(0xFFEBDAFC),
                  padding: const EdgeInsets.only(top: 16, bottom: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 24.0),
                        child: Text(
                          "Infosys Subsidiaries",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            color: Color(0xFF0A2540),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        height: 200,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 30),
                          children: [
                            Container(
                              width: 280,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                image: const DecorationImage(
                                  image: AssetImage('assets/images/wongdoody.jpeg'),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            const SizedBox(width: 30),
                            Container(
                              width: 280,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                image: const DecorationImage(
                                  image: AssetImage('assets/images/kaleidoscope.jpeg'),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      bottomNavigationBar: const _BottomNavBar(),
    );
  }

  Future<void> _openSeatsBottomSheet(BuildContext context, String seatNumber) async {
    final now = DateTime.now();
    final headerDate = "${now.day.toString().padLeft(2, '0')}-${_monthName(now.month)}-${now.year}";
    final int seatNo = int.tryParse(seatNumber) ?? 0;

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return SafeArea(
          top: false,
          bottom: false,
          child: Align(
            alignment: Alignment.bottomCenter,
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
              child: Container(
                width: double.infinity,
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(ctx).size.height * 0.4,
                ),
                color: Colors.white,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 8),
                    Container(
                      width: 44,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.0),
                      child: Row(
                        children: [
                          Text(
                            "Seat(s) booked:",
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                          ),
                          Spacer(),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Expanded(
                      child: ListView(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        children: [
                          _BookedCard(
                            date: headerDate,
                            cubicle: "MUM02 01 04 A $seatNumber",
                            locationLine: seatNo > 0 && seatNo < 100
                                ? 'Mumbai, ILMUMBAISTP, SDB01, SLOT-3, FULL-DAY, A'
                                : 'Mumbai, ILMUMBAISTP, SDB01, SLOT-1, 8AM-1PM, A',
                            onChange: () {
                              Navigator.pop(context);
                              Navigator.push(context, MaterialPageRoute(builder: (_) => const BookSeatScreen()));
                            },
                            onCancel: () => Navigator.pop(context),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  static String _monthName(int month) {
    const months = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
    return months[month - 1];
  }
}

class _BottomNavBar extends StatefulWidget {
  const _BottomNavBar();

  @override
  State<_BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<_BottomNavBar> {
  int _current = 2;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      child: BottomAppBar(
        color: Colors.transparent,
        elevation: 0,
        child: Container(
          height: 58,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavIcon(
                icon: Icons.menu,
                selected: _current == 0,
                onTap: () => setState(() => _current = 0),
              ),
              _NavIcon(
                icon: Icons.search,
                selected: _current == 1,
                onTap: () => setState(() => _current = 1),
              ),
              _NavIcon(
                icon: Icons.home_outlined,
                selected: _current == 2,
                highlightCircle: true,
                onTap: () => setState(() => _current = 2),
              ),
              _NavIcon(
                icon: Icons.notifications_none_rounded,
                selected: _current == 3,
                showDot: true,
                onTap: () => setState(() => _current = 3),
              ),
              _NavIcon(
                icon: Icons.person_outline_rounded,
                selected: _current == 4,
                onTap: () => setState(() => _current = 4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavIcon extends StatelessWidget {
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;
  final bool showDot;
  final bool highlightCircle;

  const _NavIcon({
    required this.icon,
    required this.selected,
    required this.onTap,
    this.showDot = false,
    this.highlightCircle = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    const active = Color(0xFF8626C3);
    final inactive = Colors.black54;

    Widget iconWidget = Icon(icon, size: 24, color: selected ? active : inactive);

    if (highlightCircle && selected) {
      iconWidget = Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: active.withOpacity(0.12),
          shape: BoxShape.circle,
        ),
        alignment: Alignment.center,
        child: Icon(icon, size: 24, color: active),
      );
    }

    iconWidget = Stack(
      clipBehavior: Clip.none,
      children: [
        iconWidget,
        if (showDot)
          const Positioned(
            right: -2,
            top: -2,
            child: _Dot(),
          ),
      ],
    );

    return IconButton(onPressed: onTap, icon: iconWidget, splashRadius: 22);
  }
}

class _Dot extends StatelessWidget {
  const _Dot({super.key});
  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 8,
      height: 8,
      child: DecoratedBox(
        decoration: BoxDecoration(color: Color(0xFFFF8A00), shape: BoxShape.circle),
      ),
    );
  }
}

class _BookedCard extends StatelessWidget {
  final String date;
  final String cubicle;
  final String locationLine;
  final VoidCallback onChange;
  final VoidCallback onCancel;

  const _BookedCard({
    required this.date,
    required this.cubicle,
    required this.locationLine,
    required this.onChange,
    required this.onCancel,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 1,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 2)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Text(date, style: const TextStyle(fontSize: 12)),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(cubicle, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Text(locationLine, style: const TextStyle(fontSize: 13)),
            ),
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
              child: Row(
                children: [
                  TextButton(
                    onPressed: onChange,
                    child: const Text(
                      'Change Seat',
                      style: TextStyle(color: Color(0xFF8626C3), fontWeight: FontWeight.w700),
                    ),
                  ),
                  const SizedBox(width: 12),
                  TextButton(
                    onPressed: onCancel,
                    child: const Text(
                      'Cancel',
                      style: TextStyle(color: Color(0xFF8626C3), fontWeight: FontWeight.w700),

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

class SeatsBookedBox extends StatelessWidget {
  final double screenHeight;
  final String seatNumber;

  const SeatsBookedBox({super.key, required this.screenHeight, required this.seatNumber});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final systemDate = "${now.day.toString().padLeft(2, '0')}-${_monthName(now.month)}-${now.year}";
    final int seatNo = int.tryParse(seatNumber) ?? 0;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 12, offset: const Offset(0, 2)),
        ],
      ),
      padding: EdgeInsets.all(screenHeight * 0.027),
      margin: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Seats Booked',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF8626C3),
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  systemDate,
                  style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w400, color: Colors.black87),
                ),
                const SizedBox(height: 6),
                Text(
                  'MUM02 01 04 A $seatNumber',
                  style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black87),
                ),
                const SizedBox(height: 6),
                Text(
                  seatNo > 0 && seatNo < 100
                      ? 'Mumbai, ILMUMBAISTP, SDB01, SLOT 3, FULL-DAY, A'
                      : 'Mumbai, ILMUMBAISTP, SDB01, SLOT 1, 8AM-1PM, A',
                  style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey.shade800),
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(10),
            child: Icon(Icons.arrow_forward_ios, size: 13),
          ),
        ],
      ),
    );
  }

  static String _monthName(int month) {
    const months = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
    return months[month - 1];
  }
}

class InfoCard extends StatelessWidget {
  final String title;
  final String content;
  final String buttonText;

  const InfoCard({super.key, required this.title, required this.content, required this.buttonText});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.09), blurRadius: 14, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF8626C3))),
          const SizedBox(height: 7),
          Expanded(child: Text(content, style: const TextStyle(fontSize: 14, color: Color(0xFF555555), height: 1.4))),
          const SizedBox(height: 4),
          const Divider(color: Colors.grey, thickness: 1),
          const SizedBox(height: 4),
          Align(
            alignment: Alignment.bottomLeft,
            child: TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(padding: EdgeInsets.zero),
              child: Text(buttonText,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF8626C3))),
            ),
          ),
        ],
      ),
    );
  }
}

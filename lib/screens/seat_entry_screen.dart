// ignore_for_file: library_private_types_in_public_api
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'book_seat_screen.dart';
import 'home_screen.dart';

class SeatEntryScreen extends StatefulWidget {
  const SeatEntryScreen({super.key});

  @override
  _SeatEntryScreenState createState() => _SeatEntryScreenState();
}

class _SeatEntryScreenState extends State<SeatEntryScreen> {
  final TextEditingController _seatController = TextEditingController();
  String? storedSeatNumber;

  @override
  void initState() {
    super.initState();
    _loadSeatNumber();
  }

  Future<void> _loadSeatNumber() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      storedSeatNumber = prefs.getString('seatNumber');
    });
  }

  Future<void> _saveSeatNumber() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('seatNumber', _seatController.text);
    setState(() {
      storedSeatNumber = _seatController.text;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.grey[21],
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 60.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image.asset(
                        'assets/images/symbol.png',
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Managed by your organization',
                  style: TextStyle(color: Colors.blueGrey, fontSize: 12),
                ),
                const SizedBox(height: 40),
                const Text(
                  'Enter your PIN',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),

                TextField(
                  controller: _seatController,
                  obscureText: true,
                  obscuringCharacter: '•',
                  decoration: const InputDecoration(
                    hintText: 'PIN',
                    hintStyle: TextStyle(color: Colors.grey),
                    border: UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
                    focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey, width: 1)),
                    enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
                  ),
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 24),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: () async {
                    await _saveSeatNumber();

                    // Show full-screen image for 1 second, then go to Home
                    // Use pushReplacement so back does not return to overlay
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        fullscreenDialog: true,
                        builder: (_) => const _SplashOverlay(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  ),
                  child: const Text('OK', style: TextStyle(color: Colors.grey, fontSize: 14)),
                ),
                const SizedBox(height: 30),

                GestureDetector(
                  onTap: () {
                    // Add forgot functionality if needed
                    // print('Forgot PIN tapped');
                  },
                  child: const Text(
                    'Forgot your PIN, or need to change it?',
                    style: TextStyle(color: Colors.lightBlueAccent, fontSize: 14),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Temporary full-screen overlay that auto-navigates after 1 second
class _SplashOverlay extends StatefulWidget {
  const _SplashOverlay();

  @override
  State<_SplashOverlay> createState() => _SplashOverlayState();
}

class _SplashOverlayState extends State<_SplashOverlay> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // subtle fade under the image
      body: SizedBox.expand(
        child: Image.asset(
          'assets/images/slaphpage.jpeg', // TODO: your splash image
          fit: BoxFit.cover, // fill entire screen
        ),
      ),
    );
  }
}

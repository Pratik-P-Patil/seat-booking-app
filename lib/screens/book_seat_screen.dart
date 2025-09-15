// ignore_for_file: library_private_types_in_public_api
import 'package:my_infy_me/widgets/disclosure_section_widget.dart';
import 'package:my_infy_me/screens/seat_entry_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BookSeatScreen extends StatefulWidget {
  const BookSeatScreen({super.key});

  @override
  _BookSeatScreenState createState() => _BookSeatScreenState();
}

class _BookSeatScreenState extends State<BookSeatScreen> {
  String selectedCity = 'Mumbai';
  String selectedDC = 'ILMUMBAISTP';
  String selectedBuilding = 'SDB01';
  String selectedFloor = 'SLOT-1, 8AM-1PM';
  String selectedWing = 'A';
  String selectedAllocation = 'General';

  final List<String> cities = ['Mumbai', 'Pune', 'Bangalore'];
  final List<String> dcOptions = ['ILMUMBAISTP', 'PUNE', 'BLRSTP'];
  final List<String> buildings = ['SDB01'];
  final List<String> floors = [
    'SLOT-1, 8AM-1PM',
    'SLOT-3, FULL-DAY',
    'SLOT-2, 2PM-7PM'
  ];
  final List<String> wings = ['A'];

  String formattedDate = DateFormat('dd-MMM-yyyy').format(DateTime.now());
  late String selectedDate;
  late List<String> dateOptions;

  Color purple = const Color(0xFF8626C3);
  String? storedSeatNumber;

  @override
  void initState() {
    super.initState();
    DateTime today = DateTime.now();
    DateTime yesterday = today.subtract(const Duration(days: 1));
    DateTime tomorrow = today.add(const Duration(days: 1));
    DateFormat dateFormat = DateFormat('dd-MMM-yyyy');
    dateOptions = [
      dateFormat.format(tomorrow),
      dateFormat.format(yesterday),
    ];
    selectedDate = dateFormat.format(tomorrow);
    _loadSeatNumber();
  }

  Future<void> _loadSeatNumber() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      storedSeatNumber = prefs.getString('seatNumber');
    });
  }

  InputDecoration _dropDownDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: TextStyle(
        color: Colors.black.withOpacity(0.8),
        fontWeight: FontWeight.w500,
      ),
      border: const UnderlineInputBorder(),
    );
  }

  TextStyle _dropDownTextStyle() {
    return TextStyle(
      color: Colors.black.withOpacity(0.8),
      fontWeight: FontWeight.w500,
    );
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    double paddingFactor = screenWidth * 0.04;
    double cardPadding = screenWidth * 0.03;

    // Safely parse seat number to int; default 0 if null/invalid
    final int seatNo = int.tryParse(storedSeatNumber ?? '') ?? 0; // returns null on bad input, not exception [16][8]

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: purple,
        title: const Text(
          'BOOK SEAT',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SeatEntryScreen()),
            );
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert_outlined, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(paddingFactor),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- Recent Booking Card ---
              Card(
                color: Colors.white,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.zero,
                ),
                elevation: 3,
                child: Padding(
                  // Extra bottom padding to create more space inside the card
                  padding: EdgeInsets.only(
                    left: cardPadding,
                    right: cardPadding,
                    top: cardPadding,
                    bottom: cardPadding + 30,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Recent Booking',
                        style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
                      ),
                      SizedBox(height: screenHeight * 0.01),
                      Row(
                        children: [
                          Text(formattedDate, style: _dropDownTextStyle()),
                          const Spacer(),
                          // Updated BOOKED style - white bg, green border & green text
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 3),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: Colors.green, width: 1.5),
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: const Text(
                              "BOOKED",
                              style: TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1,
                                fontSize: 13,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Icon(Icons.more_vert_outlined, size: 28, color: Colors.grey),
                        ],
                      ),
                      SizedBox(height: screenHeight * 0.02),
                      Text(
                        'Cubicle: MUM02 01 04 A ${storedSeatNumber ?? "Enter seat"}',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 3),

                      // CONDITIONAL LINE per requirement
                      // If seatNo < 100 => FULL-DAY; else (>= 100) => SLOT-1, 8AM-1PM
                      Text(
                        seatNo > 0 && seatNo < 100
                            ? 'Mumbai, ILMUMBAISTP, SDB01, SLOT-3,FULL-DAY, Floor,A Wing'
                            : 'Mumbai, ILMUMBAISTP, SDB01, SLOT-1,8AM-1PM Floor,A Wing',
                        style: const TextStyle(fontSize: 14),
                      ), // Show one Text based on condition using ternary operator [2][11][4]
                    ],
                  ),
                ),
              ),

              // Gap below card
              const SizedBox(height: 40),

              const Text(
                'Provide your DC and building preferences',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              SizedBox(height: screenHeight * 0.01),

              DropdownButtonFormField<String>(
                value: selectedDate,
                decoration: _dropDownDecoration('Date'),
                style: _dropDownTextStyle(),
                items: dateOptions
                    .map((value) => DropdownMenuItem<String>(
                  value: value,
                  child: Text(value, style: _dropDownTextStyle()),
                ))
                    .toList(),
                onChanged: (newValue) => setState(() => selectedDate = newValue!),
              ),
              SizedBox(height: screenHeight * 0.02),

              DropdownButtonFormField<String>(
                value: selectedCity,
                decoration: _dropDownDecoration('City'),
                style: _dropDownTextStyle(),
                items: cities
                    .map((value) => DropdownMenuItem<String>(
                  value: value,
                  child: Text(value, style: _dropDownTextStyle()),
                ))
                    .toList(),
                onChanged: (newValue) => setState(() => selectedCity = newValue!),
              ),
              SizedBox(height: screenHeight * 0.02),

              DropdownButtonFormField<String>(
                value: selectedDC,
                decoration: _dropDownDecoration('DC'),
                style: _dropDownTextStyle(),
                items: dcOptions
                    .map((value) => DropdownMenuItem<String>(
                  value: value,
                  child: Text(value, style: _dropDownTextStyle()),
                ))
                    .toList(),
                onChanged: (newValue) => setState(() => selectedDC = newValue!),
              ),
              SizedBox(height: screenHeight * 0.02),

              const Text('Allocation', style: TextStyle(fontSize: 16)),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _allocationOption('Account'),
                    _allocationOption('Unit/Subunit'),
                    _allocationOption('General'),
                  ],
                ),
              ),
              SizedBox(height: screenHeight * 0.02),

              DropdownButtonFormField<String>(
                value: selectedBuilding,
                decoration: _dropDownDecoration('Building Number'),
                style: _dropDownTextStyle(),
                items: buildings
                    .map((value) => DropdownMenuItem<String>(
                  value: value,
                  child: Text(value, style: _dropDownTextStyle()),
                ))
                    .toList(),
                onChanged: (newValue) => setState(() => selectedBuilding = newValue!),
              ),
              SizedBox(height: screenHeight * 0.02),

              // Floor + Wing row
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: selectedFloor,
                      decoration: _dropDownDecoration('Floor'),
                      style: _dropDownTextStyle(),
                      items: floors
                          .map((value) => DropdownMenuItem<String>(
                        value: value,
                        child: Text(value, style: _dropDownTextStyle()),
                      ))
                          .toList(),
                      onChanged: (newValue) => setState(() => selectedFloor = newValue!),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: selectedWing,
                      decoration: _dropDownDecoration('Wing'),
                      style: _dropDownTextStyle(),
                      items: wings
                          .map((value) => DropdownMenuItem<String>(
                        value: value,
                        child: Text(value, style: _dropDownTextStyle()),
                      ))
                          .toList(),
                      onChanged: (newValue) => setState(() => selectedWing = newValue!),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Available Seats section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    )
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text('Available Seats',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    Text(
                      '0',
                      style: TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                        fontSize: 26,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
              const DisclosureSectionWidget(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _allocationOption(String label) {
    return Row(
      children: [
        Radio<String>(
          value: label,
          groupValue: selectedAllocation,
          onChanged: (value) {
            setState(() => selectedAllocation = value!);
          },
          activeColor: purple,
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(width: 8),
      ],
    );
  }
}

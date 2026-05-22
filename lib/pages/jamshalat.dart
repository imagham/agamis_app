// lib/pages/jamshalat.dart

import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:noteapp/pages/home_page.dart';
import 'package:noteapp/theme/app_theme.dart';
import 'package:noteapp/pages/doa.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:noteapp/pages/dzikir.dart';
import 'package:noteapp/pages/kiblat.dart';


class JamShalat extends StatefulWidget {
  const JamShalat({super.key});

  @override
  State<JamShalat> createState() => _JamShalatState();
}

class _JamShalatState extends State<JamShalat> {
  // ================= DATA =================
  Map<String, dynamic>? timings;

  bool isLoading = true;

  String city = "Jakarta";

  late Timer _timer;

  // ================= CONTROLLER =================
  final TextEditingController cityController =
      TextEditingController();

  // ================= GET ACTIVE PRAYER =================
  String getActivePrayer() {
    if (timings == null) {
      return "";
    }

    final now = TimeOfDay.now();

    final prayers = {
      "Subuh": timings!['Fajr'],
      "Dzuhur": timings!['Dhuhr'],
      "Ashar": timings!['Asr'],
      "Maghrib": timings!['Maghrib'],
      "Isya": timings!['Isha'],
    };

    final nowMinutes =
        now.hour * 60 + now.minute;

    for (final prayer in prayers.entries) {
      final parts = prayer.value
          .toString()
          .split(":");

      final prayerHour =
          int.parse(parts[0]);

      final prayerMinute =
          int.parse(parts[1]);

      final prayerMinutes =
          prayerHour * 60 + prayerMinute;

      if (prayerMinutes > nowMinutes) {
        return prayer.key;
      }
    }

    return "Subuh";
  }

  // ================= NEXT PRAYER TEXT =================
  String nextPrayerText() {
    if (timings == null) {
      return "Loading...";
    }

    final now = TimeOfDay.now();

    final prayers = {
      "Subuh": timings!['Fajr'],
      "Dzuhur": timings!['Dhuhr'],
      "Ashar": timings!['Asr'],
      "Maghrib": timings!['Maghrib'],
      "Isya": timings!['Isha'],
    };

    final nowMinutes =
        now.hour * 60 + now.minute;

    for (final prayer in prayers.entries) {
      final parts = prayer.value
          .toString()
          .split(":");

      final prayerHour =
          int.parse(parts[0]);

      final prayerMinute =
          int.parse(parts[1]);

      final prayerMinutes =
          prayerHour * 60 + prayerMinute;

      if (prayerMinutes > nowMinutes) {
        final diff =
            prayerMinutes - nowMinutes;

        final hours = diff ~/ 60;

        final minutes = diff % 60;

        if (hours > 0) {
          return "$hours Jam $minutes Menit lagi ${prayer.key}";
        }

        return "$minutes Menit lagi ${prayer.key}";
      }
    }

    return "Menunggu waktu Subuh";
  }

  // ================= GET PRAYER TIME =================
  Future<void> getPrayerTime() async {
    try {
      setState(() {
        isLoading = true;
      });

      final url = Uri.parse(
        'https://api.aladhan.com/v1/timingsByCity?city=$city&country=Indonesia&method=2',
      );

      final response = await http.get(url);

      final data = jsonDecode(response.body);

      setState(() {
        timings = data['data']['timings'];

        isLoading = false;
      });
    } catch (e) {
      debugPrint(e.toString());

      setState(() {
        isLoading = false;
      });
    }
  }

  // ================= SEARCH CITY =================
  void searchCity() {
    if (cityController.text.trim().isEmpty) {
      return;
    }

    setState(() {
      city = cityController.text.trim();
    });

    getPrayerTime();

    FocusScope.of(context).unfocus();
  }

  // ================= INIT =================
  @override
  void initState() {
    super.initState();

    getPrayerTime();

    _timer = Timer.periodic(
      const Duration(minutes: 1),
      (timer) {
        setState(() {});
      },
    );
  }

  // ================= DISPOSE =================
  @override
  void dispose() {
    cityController.dispose();

    _timer.cancel();

    super.dispose();
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
  int _currentIndex = 2;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F8),

      body: SafeArea(
        child: Column(
          children: [
            // ================= TOP SECTION =================
            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(20),

              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF0F766E),
                    Color(0xFF134E4A),
                  ],
                ),

                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,

                    children: [
                      Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,

                        children: [
                          const Text(
                            "Prayer Time",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 26,
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 5),

                          Text(
                            city,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),

                      Container(
                        padding:
                            const EdgeInsets.all(14),

                        decoration: BoxDecoration(
                          color: Colors.white
                              .withOpacity(0.15),

                          borderRadius:
                              BorderRadius.circular(20),
                        ),

                        child: const Icon(
                          Icons.mosque,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  // ================= SEARCH =================
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius:
                          BorderRadius.circular(18),
                    ),

                    child: TextField(
                      controller: cityController,

                      onSubmitted: (value) {
                        searchCity();
                      },

                      decoration: InputDecoration(
                        hintText:
                            "Cari kota... contoh: Bandung",

                        prefixIcon: const Icon(
                          Icons.location_city,
                        ),

                        suffixIcon: IconButton(
                          onPressed: searchCity,

                          icon: const Icon(
                            Icons.search,
                          ),
                        ),

                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(18),

                          borderSide:
                              BorderSide.none,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // ================= NEXT PRAYER =================
                  Container(
                    width: double.infinity,

                    padding: const EdgeInsets.all(18),

                    decoration: BoxDecoration(
                      color:
                          Colors.white.withOpacity(0.12),

                      borderRadius:
                          BorderRadius.circular(22),

                      border: Border.all(
                        color: Colors.white24,
                      ),
                    ),

                    child: Row(
                      children: [
                        Container(
                          padding:
                              const EdgeInsets.all(12),

                          decoration: BoxDecoration(
                            color: Colors.white
                                .withOpacity(0.15),

                            shape: BoxShape.circle,
                          ),

                          child: const Icon(
                            Icons.access_time,
                            color: Colors.white,
                          ),
                        ),

                        const SizedBox(width: 15),

                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment
                                    .start,

                            children: [
                              const Text(
                                "Shalat Selanjutnya",
                                style: TextStyle(
                                  color:
                                      Colors.white70,
                                  fontSize: 13,
                                ),
                              ),

                              const SizedBox(height: 4),

                              Text(
                                nextPrayerText(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight:
                                      FontWeight.bold,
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

            // ================= CONTENT =================
            Expanded(
              child: isLoading
                  ? const Center(
                      child:
                          CircularProgressIndicator(),
                    )
                  : ListView(
                      padding:
                          const EdgeInsets.all(20),

                      children: [
                        prayerCard(
                          "Subuh",
                          timings!['Fajr'],
                          Icons.dark_mode,
                        ),

                        prayerCard(
                          "Dzuhur",
                          timings!['Dhuhr'],
                          Icons.wb_sunny,
                        ),

                        prayerCard(
                          "Ashar",
                          timings!['Asr'],
                          Icons.sunny,
                        ),

                        prayerCard(
                          "Maghrib",
                          timings!['Maghrib'],
                          Icons.nightlight_round,
                        ),

                        prayerCard(
                          "Isya",
                          timings!['Isha'],
                          Icons.mode_night,
                        ),
                      ],
                    ),
            ),
          ],
        ),
      ),
        bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 15, left: 30, right: 30),

        child: Container(
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 15,
                offset: Offset(0, 8),
              ),
            ],
            borderRadius: BorderRadius.circular(20),
            border: Border.all(width: 1, color: AppTheme.greenDark),
          ),
          child: ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(20),

            child: SizedBox(
              height: 70,
              child: BottomNavigationBar(
                currentIndex: _currentIndex,
                onTap: (index) {
                  setState(() {
                    _currentIndex = index;

                    if (index == 0) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const Kiblat()),
                      );
                    }

                    if (index == 1) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const Dzikir()),
                      );
                    }

                    if (index == 2) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const Doa()),
                      );
                    }

                    if (index == 3) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const JamShalat(),
                        ),
                      );
                    }
                  });
                },
                type: BottomNavigationBarType
                    .fixed, // Pakai 'fixed' agar semua teks menu muncul
                selectedItemColor: AppTheme.greenDark, // Warna saat aktif
                unselectedItemColor: Colors.grey, // Warna saat tidak aktif
                backgroundColor: Colors.white, // Warna background navbar
                elevation: 8,
                // Sedikit bayangan di atas navbar
                items: const [
                  BottomNavigationBarItem(
                    icon: FaIcon(FontAwesomeIcons.kaaba, size: 20),
                    label: "Kiblat",
                  ),

                  BottomNavigationBarItem(
                    icon: Icon(Icons.auto_stories),
                    label: "Dzikir",
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.volunteer_activism),
                    label: "Doa Harian",
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.mosque),
                    label: "Waktu Shalat",
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        // Tombol melayang (Home)
      floatingActionButton: FloatingActionButton(
        elevation: 4, // Efek bayangan biar makin melayang
        backgroundColor: AppTheme.greenDark,
        shape: const CircleBorder(), // Bikin bulat sempurna
        onPressed: () {
          Navigator.pop(context);

          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const Homepage()),
          );
        },
        child: const Icon(Icons.home_rounded, color: Colors.white, size: 30),
      ),
    );
  }

  // ================= CARD =================
  Widget prayerCard(
    String title,
    String time,
    IconData icon,
  ) {
    final bool isActive =
        getActivePrayer() == title;

    return AnimatedContainer(
      duration:
          const Duration(milliseconds: 400),

      margin: const EdgeInsets.only(bottom: 18),

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: isActive
            ? AppTheme.greenLight
            : Colors.white,

        borderRadius:
            BorderRadius.circular(24),

        border: Border.all(
          color: isActive
              ? AppTheme.greenDark
              : Colors.grey.shade200,

          width: isActive ? 2 : 1,
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),

      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,

            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppTheme.greenDark,
                  const Color(0xFF0F766E),
                ],
              ),

              borderRadius:
                  BorderRadius.circular(18),
            ),

            child: Icon(
              icon,
              color: Colors.white,
            ),
          ),

          const SizedBox(width: 18),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [
                Text(
                  title,

                  style: TextStyle(
                    fontSize: 20,
                    fontWeight:
                        FontWeight.bold,
                    color: AppTheme.greenDark,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  isActive
                      ? "Shalat berikutnya"
                      : "Sudah terjadwal",

                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 10,
            ),

            decoration: BoxDecoration(
              color: AppTheme.greenDark,

              borderRadius:
                  BorderRadius.circular(16),
            ),

            child: Text(
              time,

              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
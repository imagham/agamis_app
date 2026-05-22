import 'package:flutter/material.dart';
import 'package:noteapp/theme/app_theme.dart';
import 'package:noteapp/services/api_services.dart';
import 'dart:async';



class PrayTime extends StatefulWidget {
  const PrayTime({super.key});

  @override
  State<PrayTime> createState() => _PrayTimeState();
}

class _PrayTimeState extends State<PrayTime> {
  String selectedCity = "Jakarta";
String selectedCountry = "Indonesia";


  // ================= ACTIVE PRAYER =================
  String getActivePrayer() {
    if (timings == null) {
      return "";
    }

    final now = TimeOfDay.now();

    final prayers = {
      "Subuh": timings!['Fajr'],
      "Dzuhur": timings!['Dhuhr'],
      "Syuruq": timings!['Sunrise'],
      "Ashar": timings!['Asr'],
      "Maghrib": timings!['Maghrib'],
      "Isya": timings!['Isha'],
    };

    final nowMinutes = now.hour * 60 + now.minute;

    for (final prayer in prayers.entries) {
      final parts = prayer.value.split(":");

      final prayerHour = int.parse(parts[0]);

      final prayerMinute = int.parse(parts[1]);

      final prayerMinutes = prayerHour * 60 + prayerMinute;

      // ================= NEXT PRAYER =================
      if (prayerMinutes > nowMinutes) {
        return prayer.key;
      }
    }

    return "Subuh";
  }

  late Timer _timer;

  // ================= NEXT PRAYER =================
  String nextPrayerText() {
    if (timings == null) {
      return "Loading...";
    }

    // ================= GET CURRENT TIME =================
    final now = TimeOfDay.now();

    // ================= PRAYER SCHEDULE =================
    final prayers = {
      "Subuh": timings!['Fajr'],
      "Dzuhur": timings!['Dhuhr'],
      "Ashar": timings!['Asr'],
      "Maghrib": timings!['Maghrib'],
      "Isya": timings!['Isha'],
    };

    for (final prayer in prayers.entries) {
      // ================= SPLIT TIME =================
      final parts = prayer.value.split(":");

      final prayerHour = int.parse(parts[0]);
      final prayerMinute = int.parse(parts[1]);

      // ================= CONVERT TO MINUTES =================
      final nowMinutes = now.hour * 60 + now.minute;

      final prayerMinutes = prayerHour * 60 + prayerMinute;

      // ================= FIND NEAREST =================
      if (prayerMinutes > nowMinutes) {
        final diff = prayerMinutes - nowMinutes;

        final hours = diff ~/ 60;
        final minutes = diff % 60;

        // ================= FORMAT TEXT =================
        if (hours > 0) {
          return "$hours Jam $minutes Menit  ${prayer.key}";
        }

        return "$minutes Menit lagi ${prayer.key}";
      }
    }

    // ================= IF ALL PASSED =================
    return "Waktu Isya telah lewat";
  }

  // ================= API DATA =================
  Map<String, dynamic>? timings;
  bool isLoading = true;

  // ================= GET DATA =================
  Future<void> getPrayerData() async {
    try {
      final data = await PrayerApiService.getPrayerTimes();

      setState(() {
        timings = data['data']['timings'];
        isLoading = false;
      });
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  // ================= INIT =================
  @override
  void initState() {
    super.initState();

    getPrayerData();

    // UPDATE REALTIME
    _timer = Timer.periodic(const Duration(minutes: 1), (timer) {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      child: Stack(
        clipBehavior: Clip.none,

        children: [
          // ================= CARD CREAM =================
          Positioned(
            bottom: -40,
            left: 10,

            child: Container(
              padding: const EdgeInsets.only(top: 35),

              width: 200,
              height: 80,

              decoration: BoxDecoration(
                color: AppTheme.cream,

                borderRadius: BorderRadius.circular(50),

                border: Border(
                  left: BorderSide(color: AppTheme.greenDark, width: 8),

                  top: BorderSide(color: AppTheme.greenDark, width: 1),

                  right: BorderSide(color: AppTheme.greenDark, width: 1),

                  bottom: BorderSide(color: AppTheme.greenDark, width: 1),
                ),

                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 6,
                    offset: Offset(0, 4),
                  ),
                ],
              ),

              child: Center(
                child: Text(
                  nextPrayerText(),
                  style: theme.textTheme.bodyMedium,
                ),
              ),
            ),
          ),
          //
        
          // ================= MAIN CARD =================
          Container(
            width: double.infinity,
            height: 160,
            margin: EdgeInsets.only(top: 30, left: 10, right: 10),
            padding: const EdgeInsets.all(15),

            decoration: BoxDecoration(
              
              color: AppTheme.greenLight,

              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(15),
                topRight: Radius.circular(15),
                bottomRight: Radius.circular(15),
              ),

              border: Border(
                left: BorderSide(color: AppTheme.greenDark, width: 8),

                top: BorderSide(color: AppTheme.greenDark, width: 1),

                right: BorderSide(color: AppTheme.greenDark, width: 1),

                bottom: BorderSide(color: AppTheme.greenDark, width: 1),
              ),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Waktu Sholat", style: theme.textTheme.titleLarge),
                    Row(
                      children: [
                        Icon(Icons.location_on),
                        Text('Jakarta',style: theme.textTheme.titleSmall),
                      ],
                    )
                  
                  ],
                ),

                const SizedBox(height: 30),

                // ================= LOADING =================
                isLoading
                    ? const Center(child: CircularProgressIndicator())
                    // ================= DATA =================
                    : SingleChildScrollView(
                        scrollDirection: Axis.horizontal,

                        child: Row(
                          children: [
                            PrayerItem(
                              title: "Subuh",
                              time: timings!['Fajr'],
                              isActive: getActivePrayer() == "Subuh",
                            ),

                            const SizedBox(width: 25),
                            PrayerItem(
                              title: "Syuruq",
                              time: timings!['Sunrise'],
                              isActive: getActivePrayer() == "Syuruq",
                            ),

                            const SizedBox(width: 25),
                            PrayerItem(
                              title: "Dzuhur",
                              time: timings!['Dhuhr'],
                              isActive: getActivePrayer() == "Dzuhur",
                            ),

                            const SizedBox(width: 25),

                            PrayerItem(
                              title: "Ashar",
                              time: timings!['Asr'],
                              isActive: getActivePrayer() == "Ashar",
                            ),

                            const SizedBox(width: 25),

                            PrayerItem(
                              title: "Maghrib",
                              time: timings!['Maghrib'],
                              isActive: getActivePrayer() == "Maghrib",
                            ),

                            const SizedBox(width: 25),

                            PrayerItem(
                              title: "Isya",
                              time: timings!['Isha'],
                              isActive: getActivePrayer() == "Isya",
                            ),
                          ],
                        ),
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ================= PRAYER ITEM =================
class PrayerItem extends StatelessWidget {
  final String title;
  final String time;
  final bool isActive;

  const PrayerItem({
    super.key,
    required this.title,
    required this.time,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),

          decoration: BoxDecoration(
            color: isActive ? AppTheme.cream : Colors.transparent,

            borderRadius: BorderRadius.circular(20),

            border: isActive
                ? Border.all(color: AppTheme.greenDark, width: 1.5)
                : null,
          ),

          child: Text(
            title,

            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: AppTheme.greenDark,
              fontSize: 16,
            ),
          ),
        ),

        Text(time, style: const TextStyle(fontSize: 14)),
      ],
    );
  }
}

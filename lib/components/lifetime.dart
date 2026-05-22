import 'dart:async';
import 'package:flutter/material.dart';
import 'package:noteapp/services/api_services.dart';
import 'package:noteapp/theme/app_theme.dart';

class LiveClock extends StatefulWidget {
  const LiveClock({super.key});

  @override
  State<LiveClock> createState() =>
      _LiveClockState();
}

class _LiveClockState extends State<LiveClock> {
  

  // ================= HIJRI DATA =================
  Map<String, dynamic>? hijri;

  bool isLoading = true;

  // ================= CURRENT TIME =================
  DateTime now = DateTime.now();

  late Timer _timer;

  // ================= GET API =================
  Future<void> getPrayerData() async {
    try {

      final data =
          await PrayerApiService
              .getPrayerTimes();

      setState(() {

        hijri =
            data['data']['date']['hijri'];

        isLoading = false;
      });

    } catch (e) {

      debugPrint(e.toString());
    }
  }

  // ================= HIJRI DATE =================
  String getHijriDate() {

    if (hijri == null) {
      return "Loading...";
    }

    return "${hijri!['day']} "
        "${hijri!['month']['en']} "
        "${hijri!['year']} H";
  }

  // ================= INIT =================
  @override
  void initState() {
    super.initState();

    // API
    getPrayerData();

    // LIVE CLOCK
    _timer = Timer.periodic(
      const Duration(seconds: 1),

      (timer) {
        setState(() {
          now = DateTime.now();
        });
      },
    );
  }

  // ================= DISPOSE =================
  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {

    // ================= FORMAT =================
    String hour =
        now.hour.toString().padLeft(2, '0');

    String minute =
        now.minute.toString().padLeft(2, '0');

    String second =
        now.second.toString().padLeft(2, '0');

    // ================= COLORS =================
   

    const colorGold =
        Color(0xFFF59E0B);

    return ClipPath(
      // clipper: IslamicArchClipper(),

      child: Column(
        children: [
          Container(
            width: double.infinity,
            height: 150,
            margin: EdgeInsets.only(top:30,),

            decoration: const BoxDecoration(
              // gradient: LinearGradient(
              //   begin: Alignment.topCenter,
              //   end: Alignment.bottomCenter,
          
              //   colors: [
              //     AppTheme.greenDark,
              //     AppTheme.greenMedium,
              //   ],
              // ),
            ),
          
            child: Stack(
              alignment: Alignment.center,
          
              children: [
          
               
                // ================= CONTENT =================
                Column(
                  mainAxisAlignment:
                      MainAxisAlignment.center,
          
                  children: [
          
          
                    // // ================= BISMILLAH =================
                    // Text(
                    //   "بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ",
          
                    //   style: TextStyle(
                    //     fontSize: 16,
          
                    //     color: colorGold
                    //         .withOpacity(0.9),
                    //   ),
                    // ),
          
                    const SizedBox(height: 8),
          
                    // ================= CLOCK =================
                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
          
                      crossAxisAlignment:
                          CrossAxisAlignment
                              .baseline,
          
                      textBaseline:
                          TextBaseline.alphabetic,
          
                      children: [
          
                        Text(
                          "$hour:$minute",
          
                          style: const TextStyle(
                            fontSize: 40,
                            fontWeight:
                                FontWeight.bold,
          
                            color:AppTheme.greenDark,
          
                            letterSpacing: 1,
                          ),
                        ),
          
                        const SizedBox(width: 4),
          
                        Text(
                          second,
          
                          style: const TextStyle(
                            fontSize: 18,
          
                            fontWeight:
                                FontWeight.w500,
          
                            color: colorGold,
                          ),
                        ),
                      ],
                    ),
          
                    const SizedBox(height: 6),
          
                    // ================= DAY =================
                    Container(
                      padding:
                          const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 3,
                          ),
          
                      decoration: BoxDecoration(
                        color: AppTheme.greenMedium,
                           
          
                        borderRadius:
                            BorderRadius.circular(
                              50,
                            ),
                      ),
          
                      child: Text(
                        "${_getHariIndo(now.weekday)} • ${getHijriDate()}",
          
                        style: const TextStyle(
                          fontSize: 14,
          
                          color: Colors.white,
          
                          fontWeight:
                              FontWeight.w300,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ================= DAY NAME =================
  String _getHariIndo(int day) {

    const days = [
      "Senin",
      "Selasa",
      "Rabu",
      "Kamis",
      "Jumat",
      "Sabtu",
      "Minggu",
    ];

    return days[day - 1];
  }
}

// ================= ISLAMIC ARCH =================
// class IslamicArchClipper
//     extends CustomClipper<Path> {

//   @override
//   Path getClip(Size size) {

//     var path = Path();

//     path.moveTo(0, size.height);

//     path.lineTo(
//       0,
//       size.height * 0.3,
//     );

//     path.cubicTo(
//       0,
//       size.height * 0.1,

//       size.width * 0.25,
//       0,

//       size.width * 0.5,
//       0,
//     );

//     path.cubicTo(
//       size.width * 0.75,
//       0,

//       size.width,
//       size.height * 0.1,

//       size.width,
//       size.height * 0.3,
//     );

//     path.lineTo(
//       size.width,
//       size.height,
//     );

//     path.close();

//     return path;
//   }

//   @override
//   bool shouldReclip(
//     CustomClipper<Path> oldClipper,
//   ) {
//     return false;
//   }
// }
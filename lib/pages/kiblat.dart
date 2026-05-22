import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:geolocator/geolocator.dart';
import 'package:noteapp/services/qibla_services.dart';
import 'package:noteapp/theme/app_theme.dart';

class Kiblat extends StatefulWidget {
  const Kiblat({super.key});

  @override
  State<Kiblat> createState() => _KiblatState();
}

class _KiblatState extends State<Kiblat> {
  double qiblaDirection = 0;
  double compassHeading = 0;

  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    initQibla();
    listenCompass();
  }

  Future<void> initQibla() async {
    LocationPermission permission;

    permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    final direction = await QiblaService.getQiblaDirection(
      latitude: position.latitude,
      longitude: position.longitude,
    );

    setState(() {
      qiblaDirection = direction;
      isLoading = false;
    });
  }

  void listenCompass() {
    FlutterCompass.events?.listen((event) {
      setState(() {
        compassHeading = event.heading ?? 0;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final qiblaAngle = (qiblaDirection - compassHeading);

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDark ? const Color(0xFF182218) : AppTheme.cream,

      appBar: AppBar(
        title: const Text('Arah Kiblat'),
      ),

      body: isLoading
          ? Center(
              child: CircularProgressIndicator(
                color: AppTheme.greenDark,
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // ================= HEADER CARD =================
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),

                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppTheme.greenDark,
                          AppTheme.greenMedium,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),

                      borderRadius: BorderRadius.circular(28),

                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.greenDark.withOpacity(0.25),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),

                    child: Column(
                      children: [
                        const Icon(
                          Icons.explore,
                          color: Colors.white,
                          size: 42,
                        ),

                        const SizedBox(height: 14),

                        Text(
                          '${qiblaDirection.toStringAsFixed(2)}°',
                          style: Theme.of(context)
                              .textTheme
                              .titleLarge
                              ?.copyWith(
                                color: Colors.white,
                                fontSize: 38,
                              ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          'Arah Kiblat Saat Ini',
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                                color: Colors.white70,
                              ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 35),

                  // ================= COMPASS =================
                  Container(
                    width: 340,
                    height: 340,

                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isDark
                          ? const Color(0xFF243624)
                          : Colors.white,

                      border: Border.all(
                        color: AppTheme.greenMedium.withOpacity(0.3),
                        width: 5,
                      ),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),

                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // ================= OUTER COMPASS =================
                        Container(
                          width: 290,
                          height: 290,

                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppTheme.greenMedium
                                  .withOpacity(0.2),
                              width: 2,
                            ),
                          ),
                        ),

                        // ================= COMPASS ICON =================
                        Transform.rotate(
                          angle:
                              (-compassHeading * (math.pi / 180)),

                          child: Icon(
                            Icons.navigation_rounded,
                            color: AppTheme.greenDark,
                            size: 220,
                          ),
                        ),

                        // ================= QIBLA POINTER =================
                        Transform.rotate(
                          angle: (qiblaAngle * (math.pi / 180)),

                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(14),

                                decoration: BoxDecoration(
                                  color: AppTheme.greenDark,
                                  shape: BoxShape.circle,

                                  boxShadow: [
                                    BoxShadow(
                                      color: AppTheme.greenDark
                                          .withOpacity(0.3),
                                      blurRadius: 14,
                                    ),
                                  ],
                                ),

                                child: const Icon(
                                  Icons.location_on,
                                  color: Colors.white,
                                  size: 38,
                                ),
                              ),

                              const SizedBox(height: 120),
                            ],
                          ),
                        ),

                        // ================= CENTER DOT =================
                        Container(
                          width: 20,
                          height: 20,

                          decoration: BoxDecoration(
                            color: AppTheme.greenDark,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 40),

                  // ================= INFO CARD =================
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),

                    decoration: BoxDecoration(
                      color: isDark
                          ? const Color(0xFF243624)
                          : Colors.white,

                      borderRadius: BorderRadius.circular(24),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 14,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),

                    child: Row(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),

                          decoration: BoxDecoration(
                            color: AppTheme.greenLight,
                            borderRadius:
                                BorderRadius.circular(16),
                          ),

                          child: Icon(
                            Icons.info_outline,
                            color: AppTheme.greenDark,
                            size: 30,
                          ),
                        ),

                        const SizedBox(width: 16),

                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Petunjuk',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium,
                              ),

                              const SizedBox(height: 8),

                              Text(
                                'Putar perangkat Anda hingga ikon penunjuk hijau berada tepat di atas. Pastikan perangkat tidak berada dekat benda logam agar kompas lebih akurat.',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      height: 1.6,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
    );
  }
}
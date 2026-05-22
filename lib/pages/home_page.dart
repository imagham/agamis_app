import 'package:flutter/material.dart';
import 'package:noteapp/components/lifetime.dart';
import 'package:noteapp/pages/doa.dart';
import 'package:noteapp/theme/app_theme.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:noteapp/components/pray_time.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:noteapp/pages/jamshalat.dart';
import 'package:noteapp/pages/dzikir.dart';
import 'package:noteapp/pages/kiblat.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  int _currentIndex = 2;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      extendBody: true,
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SvgPicture.asset('assets/logo.svg', height: 52),
            Icon(Icons.info_outline, color: Colors.black, size: 30),
          ],
        ),
        backgroundColor: AppTheme.greenMedium,
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LiveClock(),
            PrayTime(),

            SizedBox(height: 100),

            //
            Padding(
              padding: const EdgeInsets.all(10),

              child: GridView(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),

                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 3,
                ),

                children: [
                  // ================= ITEM 1 =================
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(15),
                        topRight: Radius.circular(15),
                      ),

                      border: Border(
                        left: BorderSide(color: AppTheme.greenDark, width: 8),
                      ),

                      color: AppTheme.greenLight,

                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 6,
                          offset: Offset(0, 6),
                        ),
                      ],
                    ),

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [
                        Icon(Icons.menu_book, color: AppTheme.greenDark),

                        const SizedBox(width: 8),

                        Text(
                          "Kajian",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppTheme.greenDark,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // ================= ITEM 2 =================
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(15),
                        topRight: Radius.circular(15),
                      ),

                      border: Border(
                        left: BorderSide(color: AppTheme.greenDark, width: 8),
                      ),

                      color: AppTheme.greenLight,

                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 6,
                          offset: Offset(0, 6),
                        ),
                      ],
                    ),

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [
                        FaIcon(
                          FontAwesomeIcons.kaaba,
                          color: AppTheme.greenDark,
                        ),
                        const SizedBox(width: 8),

                        Text(
                          "Kiblat",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppTheme.greenDark,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // ================= ITEM 3 =================
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(15),
                        topRight: Radius.circular(15),
                      ),

                      border: Border(
                        left: BorderSide(color: AppTheme.greenDark, width: 8),
                      ),

                      color: AppTheme.greenLight,

                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 6,
                          offset: Offset(0, 6),
                        ),
                      ],
                    ),

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [
                        Icon(Icons.auto_stories, color: AppTheme.greenDark),

                        const SizedBox(width: 8),

                        Text(
                          "Dzikir",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppTheme.greenDark,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // ================= ITEM 4 =================
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(15),
                        topRight: Radius.circular(15),
                      ),

                      border: Border(
                        left: BorderSide(color: AppTheme.greenDark, width: 8),
                      ),

                      color: AppTheme.greenLight,

                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 6,
                          offset: Offset(0, 6),
                        ),
                      ],
                    ),

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [
                        Icon(Icons.favorite, color: AppTheme.greenDark),

                        const SizedBox(width: 8),

                        Text(
                          "Doa",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppTheme.greenDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            //
            Container(
              margin: EdgeInsets.only(bottom: 100),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.greenLight,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(15),
                  topRight: Radius.circular(15),
                  topLeft: Radius.circular(0),
                  bottomRight: Radius.circular(0),
                ),
                border: Border(
                  left: BorderSide(color: AppTheme.greenDark, width: 8),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.lightbulb_outline_rounded,
                        color: AppTheme.greenDark,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        "Inspirasi Hari Ini",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppTheme.greenDark,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Teks Arab
                  const Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      "فَإِنَّ مَعَ الْعُسْرِ يُسْرًا",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                      textAlign: TextAlign.right,
                      textDirection: TextDirection.rtl,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Arti Teks
                  const Text(
                    "\"Karena sesungguhnya sesudah kesulitan itu ada kemudahan.\"",
                    style: TextStyle(
                      fontStyle: FontStyle.italic,
                      color: Colors.black87,
                      fontSize: 13,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Sumber Teks
                  Text(
                    "- QS. Al-Insyirah: 5",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.greenDark,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            //
        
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
}

// ================= WIDGET PINTASAN MENU =================

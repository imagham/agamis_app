import 'package:flutter/material.dart';

import '../database/doa_database.dart';
import '../database/doa_harian.dart';
import '../models/doa_model.dart';
import '../theme/app_theme.dart';

class Doa extends StatefulWidget {
  const Doa({super.key});

  @override
  State<Doa> createState() => _DoaState();
}

class _DoaState extends State<Doa> {
  List<DoaModel> doaList = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final data = await DoaDatabase.instance.getAllDoa();

    // ================= INSERT PERTAMA =================
    if (data.isEmpty) {
      for (var item in doaHarian) {
        await DoaDatabase.instance.insertDoa(
          DoaModel(
            title: item['title']!,
            arab: item['arab']!,
            latin: item['latin']!,
            meaning: item['meaning']!,
          ),
        );
      }
    }

    // ================= AMBIL DATA =================
    final result = await DoaDatabase.instance.getAllDoa();

    setState(() {
      doaList = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark =
        Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDark ? const Color(0xFF182218) : AppTheme.cream,

      appBar: AppBar(
        title: const Text('Doa Harian'),
      ),

      body: doaList.isEmpty
          ? Center(
              child: CircularProgressIndicator(
                color: AppTheme.greenDark,
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: doaList.length,

              itemBuilder: (context, index) {
                final doa = doaList[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 24),
                  padding: const EdgeInsets.all(22),

                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0xFF243624)
                        : Colors.white,

                    borderRadius:
                        BorderRadius.circular(30),

                    boxShadow: [
                      BoxShadow(
                        color:
                            Colors.black.withOpacity(0.06),
                        blurRadius: 18,
                        offset: const Offset(0, 10),
                      ),
                    ],

                    border: Border.all(
                      color: AppTheme.greenLight
                          .withOpacity(0.2),
                    ),
                  ),

                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      // ================= HEADER =================
                      Row(
                        children: [
                          Container(
                            padding:
                                const EdgeInsets.all(12),

                            decoration: BoxDecoration(
                              color: AppTheme.greenLight,
                              borderRadius:
                                  BorderRadius.circular(
                                      16),
                            ),

                            child: Icon(
                              Icons.menu_book_rounded,
                              color:
                                  AppTheme.greenDark,
                              size: 28,
                            ),
                          ),

                          const SizedBox(width: 16),

                          Expanded(
                            child: Text(
                              doa.title,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    fontSize: 20,
                                  ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 28),

                      // ================= ARAB =================
                      Container(
                        width: double.infinity,
                        padding:
                            const EdgeInsets.all(20),

                        decoration: BoxDecoration(
                          color: isDark
                              ? Colors.white
                                  .withOpacity(0.04)
                              : AppTheme.cream
                                  .withOpacity(0.6),

                          borderRadius:
                              BorderRadius.circular(
                                  22),
                        ),

                        child: Text(
                          doa.arab,
                          textAlign: TextAlign.right,

                          style: TextStyle(
                            color: isDark
                                ? Colors.white
                                : Colors.black87,

                            fontSize: 30,
                            height: 2,
                            fontWeight:
                                FontWeight.w500,
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      // ================= LATIN =================
                      Text(
                        'Latin',
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(
                              color:
                                  AppTheme.greenDark,
                              fontSize: 16,
                            ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        doa.latin,
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(
                              fontStyle:
                                  FontStyle.italic,
                              height: 1.7,
                            ),
                      ),

                      const SizedBox(height: 22),

                      // ================= ARTI =================
                      Text(
                        'Arti',
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(
                              color:
                                  AppTheme.greenDark,
                              fontSize: 16,
                            ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        doa.meaning,
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(
                              height: 1.7,
                            ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
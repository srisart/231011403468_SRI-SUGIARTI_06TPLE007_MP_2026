import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: WorkshopPage());
  }
}

class WorkshopPage extends StatelessWidget {
  WorkshopPage({super.key});

  final List<Map<String, dynamic>> workshops = [
    {
      "judul": "Flutter Basic",
      "tanggal": "13 MEI 2026",
      "lokasi": "Lab KomputerA",
      "kuota": "50 Orang",
      "icon": Icons.flutter_dash,
    },
    {
      "judul": "UI/UX Design",
      "tanggal": "15 MEI 2026",
      "lokasi": "Ruang Seminar",
      "kuota": "50 Orang",
      "icon": Icons.brush,
    },
    {
      "judul": "Data Science Intro",
      "tanggal": "20 MEI 2026",
      "lokasi": "Lab Data",
      "kuota": "20 Orang",
      "icon": Icons.bar_chart,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // BACKGROUND
      backgroundColor: const Color(0xFFE5E5E5),

      // APPBAR
      appBar: AppBar(
        backgroundColor: const Color(0xFFD9A3E8),
        elevation: 0,

        leading: const Icon(Icons.menu, color: Colors.black, size: 40),

        title: const Text(
          "Workshop Kampus",
          style: TextStyle(
            color: Colors.black,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      // BODY
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: workshops.length,

        itemBuilder: (context, index) {
          final workshop = workshops[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 20),

            padding: const EdgeInsets.all(16),

            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),

            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                // ICON BULAT
                CircleAvatar(
                  radius: 42,
                  backgroundColor: Colors.grey.shade300,

                  child: Icon(workshop["icon"], size: 45, color: Colors.blue),
                ),

                const SizedBox(width: 18),

                // ISI CARD
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      // JUDUL
                      Text(
                        workshop["judul"],
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      // TANGGAL
                      Row(
                        children: [
                          const Icon(Icons.calendar_month, size: 26),

                          const SizedBox(width: 8),

                          Text(
                            workshop["tanggal"],
                            style: const TextStyle(fontSize: 18),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      // LOKASI
                      Row(
                        children: [
                          const Icon(Icons.location_on, size: 26),

                          const SizedBox(width: 8),

                          Text(
                            workshop["lokasi"],
                            style: const TextStyle(fontSize: 18),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      // KUOTA + BUTTON
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,

                        children: [
                          // KUOTA
                          Row(
                            children: [
                              const Icon(Icons.people, size: 26),

                              const SizedBox(width: 8),

                              Text(
                                "Kuota ${workshop["kuota"]}",
                                style: const TextStyle(fontSize: 18),
                              ),
                            ],
                          ),

                          // BUTTON DAFTAR
                          ElevatedButton(
                            onPressed: () {},

                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFD9A3E8),

                              foregroundColor: Colors.black,

                              elevation: 0,

                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 10,
                              ),

                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),

                            child: const Text(
                              "Daftar",
                              style: TextStyle(fontSize: 18),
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
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Workshop Kampus',
      theme: ThemeData(
        primarySwatch: Colors.purple,
      ),
      home: WorkshopPage(),
    );
  }
}

class WorkshopPage extends StatelessWidget {
  WorkshopPage({super.key});

  final List<Map<String, dynamic>> workshopList = [
    {
      'judul': 'Flutter Basic',
      'tanggal': '13 MEI 2026',
      'lokasi': 'Lab Komputer A',
      'kuota': 'Kuota 50 Orang',
      'icon': Icons.flutter_dash,
    },
    {
      'judul': 'UI/UX Design',
      'tanggal': '15 MEI 2026',
      'lokasi': 'Ruang Seminar',
      'kuota': 'Kuota 50 Orang',
      'icon': Icons.brush,
    },
    {
      'judul': 'Data Science Intro',
      'tanggal': '20 MEI 2026',
      'lokasi': 'Lab Data',
      'kuota': 'Kuota 20 Orang',
      'icon': Icons.bar_chart,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFD7A8F0),
        elevation: 0,
        title: const Text(
          'Workshop Kampus',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      drawer: Drawer(
        child: ListView(
          children: const [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Color(0xFFD7A8F0),
              ),
              child: Text(
                'Menu Workshop',
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            ListTile(
              leading: Icon(Icons.home),
              title: Text('Home'),
            ),

            ListTile(
              leading: Icon(Icons.event),
              title: Text('Workshop'),
            ),
          ],
        ),
      ),

      backgroundColor: Colors.grey.shade200,

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: workshopList.length,
        itemBuilder: (context, index) {
          final workshop = workshopList[index];

          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            margin: const EdgeInsets.only(bottom: 18),
            elevation: 3,

            child: Padding(
              padding: const EdgeInsets.all(16),

              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ICON
                  CircleAvatar(
                    radius: 35,
                    backgroundColor: Colors.grey.shade300,
                    child: Icon(
                      workshop['icon'],
                      size: 40,
                      color: Colors.blue,
                    ),
                  ),

                  const SizedBox(width: 16),

                  // ISI CARD
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          workshop['judul'],
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        // TANGGAL
                        Row(
                          children: [
                            const Icon(
                              Icons.calendar_month,
                              size: 20,
                            ),

                            const SizedBox(width: 8),

                            Text(
                              workshop['tanggal'],
                              style: const TextStyle(fontSize: 16),
                            ),
                          ],
                        ),

                        const SizedBox(height: 8),

                        // LOKASI
                        Row(
                          children: [
                            const Icon(
                              Icons.location_on,
                              size: 20,
                            ),

                            const SizedBox(width: 8),

                            Text(
                              workshop['lokasi'],
                              style: const TextStyle(fontSize: 16),
                            ),
                          ],
                        ),

                        const SizedBox(height: 8),

                        // KUOTA + BUTTON
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.people,
                                  size: 20,
                                ),

                                const SizedBox(width: 8),

                                Text(
                                  workshop['kuota'],
                                  style: const TextStyle(fontSize: 16),
                                ),
                              ],
                            ),

                            ElevatedButton(
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Berhasil daftar ${workshop['judul']}',
                                    ),
                                  ),
                                );
                              },

                              style: ElevatedButton.styleFrom(
                                backgroundColor:
                                    const Color(0xFFD7A8F0),

                                foregroundColor: Colors.black,

                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(20),
                                ),
                              ),

                              child: const Text('Daftar'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Dashboard",
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.teal,
      ),
      debugShowCheckedModeBanner: false,
      home: DashboardPage(),
    );
  }
}

class DashboardPage extends StatelessWidget {
  final List<Map<String, dynamic>> categories = [
    {"icon": Icons.shopping_bag, "label": "Produk"},
    {"icon": Icons.group, "label": "Mahasiswa"},
    {"icon": Icons.phone, "label": "Kontak"},
    {"icon": Icons.settings, "label": "Pengaturan"},
  ];

  final List<Map<String, dynamic>> recentActivity = [
    {"title": "Melihat daftar produk", "time": "10 menit lalu"},
    {"title": "Menghubungi kontak Sarah", "time": "30 menit lalu"},
    {"title": "Membuka profil mahasiswa", "time": "1 jam lalu"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard"),
        centerTitle: true,
      ),

      body: Column(
        children: [

          // ===============================
          // BAGIAN 1 — GRID KATEGORI
          // ===============================
          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: GridView.builder(
                itemCount: categories.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.1,
                ),
                itemBuilder: (context, index) {
                  final item = categories[index];
                  return Card(
                    elevation: 3,
                    color: Colors.teal.shade50,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(18),
                      onTap: () {},
                      splashColor: Colors.teal.shade100,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(item["icon"], size: 42, color: Colors.teal.shade700),
                          SizedBox(height: 10),
                          Text(
                            item["label"],
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.teal.shade900,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // ===============================
          // BAGIAN 2 — CARD INFORMASI SINGKAT
          // ===============================
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Card(
              elevation: 3,
              color: Colors.teal.shade100,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Row(
                  children: [
                    Icon(Icons.info, size: 38, color: Colors.teal.shade900),
                    SizedBox(width: 15),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Informasi Singkat",
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: Colors.teal.shade900,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            "Selamat datang! Anda memiliki 3 aktivitas hari ini.",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.teal.shade900,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          SizedBox(height: 10),

          // ===============================
          // BAGIAN 3 — LIST ACTIVITY
          // ===============================
          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: ListView.builder(
                itemCount: recentActivity.length,
                itemBuilder: (context, index) {
                  final item = recentActivity[index];
                  return Card(
                    elevation: 2,
                    child: ListTile(
                      leading: Icon(Icons.history, color: Colors.teal),
                      title: Text(item["title"]),
                      subtitle: Text(item["time"]),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

// ==========================
// Produk — dari aplikasi 1
// ==========================
class ProductGridPage extends StatelessWidget {
  final List<Map<String, String>> products = [
    {
      "name": "Jamu Kunyit Asam",
      "price": "Rp 12.000",
      "img": "assets/images/jamu.jpg",
    },
    {
      "name": "Jamu Beras Kencur",
      "price": "Rp 10.000",
      "img": "assets/images/beraskencur.jpg",
    },
    {
      "name": "Jamu Temulawak",
      "price": "Rp 15.000",
      "img": "assets/images/temulawak.jpg",
    },
    {
      "name": "Jamu Jahe Merah",
      "price": "Rp 13.000",
      "img": "assets/images/jahemerah.jpg",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Minuman Jamu Herbal"),
        centerTitle: true,
        backgroundColor: Colors.green.shade600,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: products.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.78,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemBuilder: (context, index) {
            return InkWell(
              borderRadius: BorderRadius.circular(18),
              splashColor: Colors.green.shade100,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Membuka ${products[index]['name']}")),
                );
              },
              child: Card(
                elevation: 4,
                shadowColor: Colors.black12,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 90,
                        child: Image.asset(
                          products[index]["img"]!,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) => Image.network(
                            'https://via.placeholder.com/150?text=Jamu',
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        products[index]["name"]!,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        products[index]["price"]!,
                        style: TextStyle(
                          color: Colors.green.shade700,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Spacer(),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green.shade600,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: EdgeInsets.symmetric(vertical: 10),
                          ),
                          child: Text("Beli", style: TextStyle(color: Colors.white)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// ==========================
// Profil — dari aplikasi 2
// ==========================
class ProfileCardPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profil Mahasiswa"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          splashColor: Colors.teal.shade100,
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => DetailPage()));
          },
          child: Card(
            elevation: 3,
            shadowColor: Colors.black12,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            color: Colors.teal.shade50,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(
                    radius: 45,
                    backgroundImage: AssetImage("assets/images/cewe.png"),
                  ),
                  SizedBox(height: 16),
                  Text(
                    "Siska Radika Putri",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal.shade900,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "NIM: 231080200113",
                    style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Program Studi: Infomatika",
                    style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => DetailPage()));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    ),
                    child: Text("Lihat Detail"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detail Mahasiswa")),
      body: Center(child: Text("Halaman Detail Mahasiswa", style: TextStyle(fontSize: 20))),
    );
  }
}

// ==========================
// Kontak — dari aplikasi 3 (menerima callback toggle tema)
// ==========================
class ContactListPage extends StatefulWidget {
  final Function(ThemeMode) onThemeToggle;

  const ContactListPage({required this.onThemeToggle});

  @override
  State<ContactListPage> createState() => _ContactListPageState();
}

class _ContactListPageState extends State<ContactListPage> {
  final List<Map<String, dynamic>> contacts = [
    {"name": "Rina Aulia", "phone": "0812-8888-1111", "status": "Online", "color": Colors.green},
    {"name": "Dimas Pratama", "phone": "0821-7777-2222", "status": "Offline", "color": Colors.grey},
    {"name": "Sarah Putri", "phone": "0896-5555-3333", "status": "Away", "color": Colors.orange},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Daftar Kontak"),
        centerTitle: true,
        actions: [
          PopupMenuButton<ThemeMode>(
            icon: Icon(Icons.palette, size: 20),
            onSelected: (ThemeMode mode) {
              widget.onThemeToggle(mode);
            },
            itemBuilder: (BuildContext context) => [
              PopupMenuItem<ThemeMode>(
                value: ThemeMode.light,
                child: Row(children: [Icon(Icons.light_mode, size: 18, color: Colors.amber.shade900), SizedBox(width: 8), Text("Terang")]),
              ),
              PopupMenuItem<ThemeMode>(
                value: ThemeMode.dark,
                child: Row(children: [Icon(Icons.dark_mode, size: 18, color: Colors.grey.shade600), SizedBox(width: 8), Text("Gelap")]),
              ),
            ],
          ),
          SizedBox(width: 8),
        ],
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(12),
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final item = contacts[index];
          return Card(
            margin: EdgeInsets.only(bottom: 12),
            elevation: 3,
            shadowColor: Colors.black12,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: ListTile(
              contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              leading: CircleAvatar(radius: 25, backgroundColor: Colors.teal.shade200, child: Icon(Icons.person, color: Colors.white)),
              title: Text(item["name"], style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              subtitle: Row(children: [Text(item["phone"]), SizedBox(width: 8), Container(width: 8, height: 8, decoration: BoxDecoration(color: item["color"], shape: BoxShape.circle)), SizedBox(width: 4), Text(item["status"], style: TextStyle(color: item["color"], fontSize: 13, fontWeight: FontWeight.w500))]),
              trailing: IconButton(icon: Icon(Icons.call, color: Colors.teal), onPressed: () { ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Memanggil ${item['name']}..."))); }),
            ),
          );
        },
      ),
    );
  }
}

// ==========================
// Pengaturan sederhana
// ==========================
class SettingsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Pengaturan")),
      body: Center(child: Text("Halaman Pengaturan", style: TextStyle(fontSize: 18))),
    );
  }
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme(ThemeMode mode) {
    setState(() {
      _themeMode = mode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Gabungan Aplikasi",
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorSchemeSeed: Colors.teal,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.teal,
      ),
      themeMode: _themeMode,
      debugShowCheckedModeBanner: false,
      home: DashboardPage(onThemeToggle: _toggleTheme),
    );
  }
}

class DashboardPage extends StatelessWidget {
  final Function(ThemeMode) onThemeToggle;

  DashboardPage({required this.onThemeToggle});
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
                      onTap: () {
                        // Navigate to pages based on label
                        final label = item["label"] as String;
                        if (label == 'Produk') {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => ProductGridPage()));
                        } else if (label == 'Mahasiswa') {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => ProfileCardPage()));
                        } else if (label == 'Kontak') {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => ContactListPage(onThemeToggle: onThemeToggle)));
                        } else if (label == 'Pengaturan') {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => SettingsPage()));
                        }
                      },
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

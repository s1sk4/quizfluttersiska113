import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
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
      title: 'Daftar Kontak',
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
      home: ContactListPage(onThemeToggle: _toggleTheme),
    );
  }
}

class ContactListPage extends StatefulWidget {
  final Function(ThemeMode) onThemeToggle;

  const ContactListPage({required this.onThemeToggle});

  @override
  State<ContactListPage> createState() => _ContactListPageState();
}

class _ContactListPageState extends State<ContactListPage> {
  final List<Map<String, dynamic>> contacts = [
    {
      "name": "Rina Aulia",
      "phone": "0812-8888-1111",
      "status": "Online",
      "color": Colors.green
    },
    {
      "name": "Dimas Pratama",
      "phone": "0821-7777-2222",
      "status": "Offline",
      "color": Colors.grey
    },
    {
      "name": "Sarah Putri",
      "phone": "0896-5555-3333",
      "status": "Away",
      "color": Colors.orange
    },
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
                child: Row(
                  children: [
                    Icon(Icons.light_mode, size: 18, color: Colors.amber.shade900),
                    SizedBox(width: 8),
                    Text("Terang"),
                  ],
                ),
              ),
              PopupMenuItem<ThemeMode>(
                value: ThemeMode.dark,
                child: Row(
                  children: [
                    Icon(Icons.dark_mode, size: 18, color: Colors.grey.shade600),
                    SizedBox(width: 8),
                    Text("Gelap"),
                  ],
                ),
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
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),

              /// Avatar
              leading: CircleAvatar(
                radius: 25,
                backgroundColor: Colors.teal.shade200,
                child: Icon(Icons.person, color: Colors.white),
              ),

              /// Nama + Nomor HP
              title: Text(
                item["name"],
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              subtitle: Row(
                children: [
                  Text(item["phone"]),
                  SizedBox(width: 8),

                  /// Indikator Status
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: item["color"],
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: 4),

                  /// Text status
                  Text(
                    item["status"],
                    style: TextStyle(
                      color: item["color"],
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),

              /// Tombol Telepon
              trailing: IconButton(
                icon: Icon(Icons.call, color: Colors.teal),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Memanggil }{item['name']}...")),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

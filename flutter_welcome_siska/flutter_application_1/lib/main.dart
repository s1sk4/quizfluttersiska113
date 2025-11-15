import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jamu Herbal',
      theme: ThemeData(
        primarySwatch: Colors.green,
        useMaterial3: true,
      ),
      home: ProductGridPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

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
            childAspectRatio: 0.78, // supaya lebih proporsional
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

                      /// GAMBAR – diperkecil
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

                      /// NAMA PRODUK
                      Text(
                        products[index]["name"]!,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),

                      const SizedBox(height: 6),

                      /// HARGA
                      Text(
                        products[index]["price"]!,
                        style: TextStyle(
                          color: Colors.green.shade700,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const Spacer(),

                      /// Tombol beli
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
                          child: Text(
                            "Beli",
                            style: TextStyle(color: Colors.white),
                          ),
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

import 'package:flutter/material.dart';
import 'detail_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  final List<Map<String, dynamic>> products = [
    {
      "name": "Samsung Galaxy S23",
      "image": "assets/samsung.jpeg",
      "description": "Samsung Galaxy S23 hadir dengan layar Dynamic AMOLED dan performa tinggi."
    },
    {
      "name": "iPhone 14",
      "image": "assets/iphone.jpeg",
      "description": "iPhone 14 memiliki kamera canggih dan chip A15 Bionic yang cepat."
    },
    {
      "name": "Oppo Reno 10",
      "image": "assets/oppo.jpeg",
      "description": "Oppo Reno 10 menawarkan kamera portrait terbaik di kelasnya."
    },
    {
      "name": "Xiaomi Redmi Note 12",
      "image": "assets/xiaomi.jpeg",
      "description": "Xiaomi Redmi Note 12 dikenal dengan baterai besar dan layar AMOLED."
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Daftar Produk HP"),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Image.asset(
              products[index]["image"],
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
            title: Text(products[index]["name"]),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailPage(
                    name: products[index]["name"],
                    image: products[index]["image"],
                    description: products[index]["description"],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

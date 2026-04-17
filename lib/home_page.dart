import 'package:flutter/material.dart';


class HomePage extends StatelessWidget {
  // Inisialisasi Variable
  final String name;
  final int price;
  final String imageUrl;
  final String description;

  // Constructor
  HomePage({
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.description,
  });
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Homepage'),
        titleTextStyle: TextStyle(color: Colors.white),
        backgroundColor: const Color.fromARGB(255, 104, 20, 14),
      ),
      body: Column(
        crossAxisAlignment: .start,
        children: [
          Image.network(imageUrl, height: 550, width: 550, fit: BoxFit.cover),
          Text('Harga: $price', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Text(
            name,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            child: Text(
              'Lihat Detail', 
              style: TextStyle(fontSize: 14),
            ),
            onPressed: () {
              Navigator.pushNamed(context, '/second');
            }
          ),
        ],
      ),
    );
  }
}
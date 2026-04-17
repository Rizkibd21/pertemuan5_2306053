import 'package:flutter/material.dart';
import 'second_page.dart';
import 'home_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final String name = 'Adidas Samba Nusantara Series Sumatra';
  final int price = 21000;
  final String imageUrl = 'https://images.tokopedia.net/img/cache/700/VqbcmM/2025/4/3/c09d78d4-ed1b-4ac2-ae0f-bb2d28cec38b.jpg.webp';
  final String description = 'Adidas Samba Nusantara Series Sumatra merupakan edisi spesial yang mengangkat kekayaan budaya Pulau Sumatra ke dalam desain sepatu klasik yang ikonik. Menggabungkan siluet legendaris Samba dengan sentuhan etnik khas seperti motif ulos dan songket, sepatu ini menghadirkan perpaduan harmonis antara gaya modern dan nilai tradisional. Penggunaan warna-warna earthy yang hangat semakin memperkuat karakter budaya Sumatra, sementara logo Adidas tetap tampil elegan sebagai identitas global yang berpadu dengan nuansa lokal.';
  
  // Widget Builder
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Inisialiasasi
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(
          name:name,
          price:price,
          imageUrl:imageUrl,
          description:description,
        ),
        '/second': (context) => SecondPage(
          name:name,
          price:price.toString(),
          imageUrl:imageUrl,
          description:description,
        ),
      },
    );
  }
}


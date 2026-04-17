import 'package:flutter/material.dart';
import 'second_page.dart';
import 'home_page.dart';


void main() {
  runApp(MyApp()
  );
}

class MyApp extends StatelessWidget {
final String name = "Mobil Tua";
final String price = "Rp. 100.000";
final String imageUrl = "https://picsum.photos/id/111/367/267";
final String description = "Deskripsi produk atau item yang ditampilkan di halaman utama.";

  @override
     Widget build(BuildContext context){
      return MaterialApp(
        initialRoute: '/',
        routes: {
          '/': (context) => HomePage(
            name: name, 
            price: price, 
            imageUrl: imageUrl,
            description: description,
            ),
          '/second': (context) => SecondPage(
            name: name, 
            price: price, 
            imageUrl: imageUrl,
            description: description,
          ),
        },
      );
    }
  }
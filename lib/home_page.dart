import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  final String name;
  final String price;
  final String imageUrl;
  final String description;

  const HomePage({
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Halaman Utama"),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          Image.network(imageUrl, width: 200, height: 300, fit: BoxFit.cover),
          Text(name,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)
              ),
          Text(
            price.toString(),
            style: TextStyle(fontSize: 20, color: Colors.green),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            child: Text("Lihat Detail"),
            onPressed: () {
              Navigator.pushNamed(context, '/second');
            },
          ),
        ],
      ),
    );
  }
}
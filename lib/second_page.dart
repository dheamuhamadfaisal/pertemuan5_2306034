import 'package:flutter/material.dart';

class SecondPage extends StatelessWidget{
  final String name;
  final String price; 
  final String imageUrl;
  final String description;


  const SecondPage({
    required this.name,
    required this.price, 
    required this.imageUrl,
    required this.description,
  });


  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text("Halaman Kedua"),
        backgroundColor: Colors.green,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            imageUrl, 
            width: double.infinity, 
            height: 300, 
            fit: BoxFit.cover
          ),
          Text(name, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          Text(price, style: TextStyle(fontSize: 20, color: Colors.green)),
          Text(description, style: TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
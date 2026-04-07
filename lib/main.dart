import 'package:flutter/material.dart';
import 'second_page.dart';
import 'home_page.dart';

void main() {
  runApp(MyApp());
}


class MyApp extends StatelessWidget{
  //initialisasi data Produk
  final String name = "Produk A";
  final int price = 100000;
  final String imageUrl = "https://picsum.photos/200/300";
  final String description = "Deskripsi Produk A";

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/',
      routes: {
        '/': (context) =>
        HomePage(name: name, price: price, imageUrl: imageUrl),
        '/second': (context) => 
        SecondPage(name: name, price: price, imageUrl: imageUrl, description: description)
      },
    );
  }
}
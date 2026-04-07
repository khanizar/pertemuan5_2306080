import 'package:flutter/material.dart';

class SecondPage extends  StatelessWidget {
  final String name;
  final int price;
  final String imageUrl;
  final String description;
  const SecondPage({
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.description
  });
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Halaman Kedua"),
        backgroundColor: Colors.cyan,
      ),
      body: Column(
        children: [
            Image.network(imageUrl, width: double.infinity, height: 500, fit: BoxFit.cover,),
            Text(price.toString(),),
            Text(name, style: TextStyle(fontSize: 18, fontWeight: .bold),),
            Text(description, style: TextStyle(fontSize: 18, fontWeight: .bold),),
            SizedBox(height: 20,),
            ElevatedButton(
              child: Text("Kembali", style: TextStyle(fontSize: 14),),
              onPressed: (){
                Navigator.pop(context);
              },
            )
          ],
      ),
    );
  }
}
import 'package:flutter/material.dart';


class HomePage  extends StatelessWidget {
  final String name;
  final int price;
  final String imageUrl;

  const HomePage({
    required this.name,
    required this.price,
    required this.imageUrl
  });
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Halaman Home"),
        backgroundColor: Colors.purple,
      ),
      body: Column(
        crossAxisAlignment: .start,
          children: [
            Image.network(imageUrl, width: 200, height: 300, fit: BoxFit.cover,),
            Text(price.toString(),),
            Text(name, style: TextStyle(fontSize: 18, fontWeight: .bold),),
            SizedBox(height: 20,),
            ElevatedButton(
              child: Text("Lihat detail", style: TextStyle(fontSize: 14),),
              onPressed: (){
                Navigator.pushNamed(context, '/second');
              },
            )
          ],
      )
    );
  }
}
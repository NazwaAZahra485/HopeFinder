import 'package:flutter/material.dart';

class LastGempaScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<LastGempaScreen> createState() => _LastGempaScreenState();
}

class _LastGempaScreenState extends State<LastGempaScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // TODO: Tambahin Back Button
      ),
      body: Column( // TODO: Bikin center
        children: [
        // Gempa Terakhir
        Text(
          "Gempa Terakhir - BMKG",
          style: TextStyle(
            color: Colors.amber,
            fontWeight: FontWeight.w300,
            // TODO: Ganti font family
          ),
        ),

        // Filter
        Row(
          children: [
            // Semua
            GestureDetector(
              onTap: () => Text("tap"), // TODO: filter semua muncul
              child: Container( // TODO: Kasih Dekorasi
                child:Text("Semua", 
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w300,
                    // TODO: Ganti Font Family
                  )
                ),
              ),
            ),

            // Deket User
            GestureDetector(
              onTap: () => Text("tap"), // TODO: filter deket user
              child: Container( // TODO: Kasih Dekorasi
                child:Text("Dekat User", 
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w300,
                    // TODO: Ganti Font Family
                  )
                ),
              ),
            ),
            // SR >= 4.5
            GestureDetector(
              onTap: () => Text("tap"), // TODO: filter diatas 4.5
              child: Container( // TODO: Kasih Dekorasi
                child:Text("Diatas 4.5 SR", 
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w300,
                    // TODO: Ganti Font Family
                  )
                ),
              ),
            ),
          ],
        ),
        
        // toList info card
        Column(
          children: [
            // TODO: toList Info Card Gempa
          ],
        ),

        // credit
        Text("Sumber BMKG") // TODO: Sync kapan terakhir ngambil data
        ],
      )
    );
  }
}
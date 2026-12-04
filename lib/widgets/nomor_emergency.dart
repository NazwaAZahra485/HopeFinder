import 'package:flutter/material.dart';

class NomorEmergency extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Nomor Darurat
        GestureDetector(
          onTap: () => Text("tap"), // TODO: telpon nomor darurat umum
          child: Container( // TODO: Kasih Dekorasi bg kuning
            child: Column( children: [
              Text("Nomor Darurat", 
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  // TODO: Ganti Font Family
                )),
              Text("112", 
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  // TODO: Ganti Font Family
                )),
            ],)
          ),
        ),
        // Polisi
        GestureDetector(
          onTap: () => Text("tap"), // TODO: telepon polisi
          child: Container( // TODO: Kasih Dekorasi bg kuning
            child: Column( children: [
              Text("Polisi", 
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  // TODO: Ganti Font Family
                )),
              Text("110", 
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  // TODO: Ganti Font Family
                )),
            ],)
          ),
        ),
        // Tim SAR
        GestureDetector(
          onTap: () => Text("tap"), // TODO: telepon tim sar
          child: Container( // TODO: Kasih Dekorasi bg kuning
            child: Column( children: [
              Text("Tim Basarnas", 
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  // TODO: Ganti Font Family
                )),
              Text("115", 
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  // TODO: Ganti Font Family
                )),
            ],)
          ),
        ),
        // Ambulan
        GestureDetector(
          onTap: () => Text("tap"), // TODO: telepon ambulan
          child: Container( // TODO: Kasih Dekorasi bg kuning
            child: Column( children: [
              Text("Ambulan", 
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  // TODO: Ganti Font Family
                )),
              Text("119", 
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  // TODO: Ganti Font Family
                )),
            ],)
          ),
        ),
      ],
    );
  }
}


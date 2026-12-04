import 'package:flutter/material.dart';
import 'package:hope_finder/widgets/nomor_emergency.dart';

class EvacuationScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<EvacuationScreen> createState() => _EvacuationScreenState();
}

class _EvacuationScreenState extends State<EvacuationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Kasih back button
      ),
      body: Column(
        children: [
          // Row Langkah & Button SOS
          Row(
            children: [
              // Langkah
              Text(""), // TODO: Sync with ini step ke berapa
              
              // SOS Button
              GestureDetector(
                onTap: () => Text("tap"), // TODO: Pindah ke SOS Screen
                child: Container( // TODO: Kasih Dekorasi bg kuning
                  child: Text(
                    "SOS Senter & Sirine", 
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w300,
                      // TODO: Ganti Font Family
                    ))
                ),
              )
            ],
          ),

          // Progress Bar
          Row(
            children: [
              // TODO: Pake toList tergantung berapa banyak instruksi
            ],
          ),

          // Instructions TODO: Masukin Info Card
          // Ulangi Suara
          GestureDetector(
            onTap: () => Text("tap"), // TODO: dengerin ulang audio
            child: Container( // TODO: Kasih Dekorasi
              child: Text(
                "Ulangi Suara", 
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w300,
                  // TODO: Ganti Font Family
                )
              )
            )
          ),

          // Row Suara & Next Step
          Row(
            children: [
              // Previous Step
              GestureDetector(
                onTap: () => Text("tap"), // TODO: ganti step sebelumnya
                child: Container( // TODO: Kasih Dekorasi
                  child: Text(
                    "Langkah Sebelumnya", 
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      // TODO: Ganti Font Family
                    )
                  )
                )
              ),

              // Next Step
              GestureDetector(
                onTap: () => Text("tap"), // TODO: ganti next step
                child: Container( // TODO: Kasih Dekorasi
                  child: Text(
                    "Langkah Berikutnya", 
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      // TODO: Ganti Font Family
                    )
                  )
                )
              ),
            ],
          ),

          // Row Nomor Emergency
          NomorEmergency()
        ],
      )
    );
  }
}
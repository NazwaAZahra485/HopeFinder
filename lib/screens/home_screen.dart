import 'package:flutter/material.dart';
import 'package:hope_finder/screens/evacuation_screen.dart';
import 'package:hope_finder/screens/last_gempa_screen.dart';
import 'package:hope_finder/screens/sos_screen.dart';
import 'package:hope_finder/screens/tas_siaga_screen.dart';
import 'package:hope_finder/widgets/navigation.dart';
import 'package:hope_finder/widgets/nomor_emergency.dart';

class HomeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isSiaga = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        // TODO: Jarak buat safe area
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            // Siaga Button
            GestureDetector(
              onTap: () => go(context, const EvacuationScreen()), 
              child: Container(
                decoration: isSiaga == false? 
                  BoxDecoration(
                    border: Border.all(color: Colors.green, width: 3.0),
                    color: Colors.blueGrey
                  ) : 
                  BoxDecoration(
                    color: Colors.red
                  ),
                child: Text("") // TODO: Isi text kalo siaga or not
              ),
            ),

            // Row Tas & SOS Sirine
            Row(
              children: [
                // Tas Siap Siaga
                GestureDetector(
                  onTap: () => go(context, const TasSiagaScreen()),
                  child: Container( // TODO: Kasih Dekorasi
                    child: Column( children: [
                      Text("Tas Siap Siaga", 
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          // TODO: Ganti Font Family
                        )),
                      Text("? dari ? siap") //TODO: Tracking checkbox di tas screen
                    ],)
                  ),
                ),

                // SOS Senter & Sirine
                GestureDetector(
                  onTap: () => go(context, const SosScreen()),
                  child: Container( // TODO: Kasih Dekorasi
                    child: Column( children: [
                      Text("SOS Senter & Sirine", 
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          // TODO: Ganti Font Family
                        )),
                    ],)
                  ),
                )
              ],
            ),

            // Booklet
            GestureDetector(
              onTap: () => Text("tap"), // TODO: Pindah ke screen booklet
              child: Container( // Kasih Dekorasi
                child: Column( children: [
                  Text("Petunjuk Evakuasi", 
                    style: TextStyle(
                      color: Colors.amber,
                      fontWeight: FontWeight.w300,
                      // TODO: Ganti Font Family
                    )),
                  Text("Sebelum Saat Sesudah", 
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      // TODO: Ganti Font Family
                    )),
                ],)
              ),
            ),

            // Gempa Terakhir
            GestureDetector(
              onTap: () => go(context, const LastGempaScreen()),
              child: Container( // TODO: Kasih Dekorasi bg item maybe
                child: Column( children: [
                  Text("Gempa Terakhir", 
                    style: TextStyle(
                      color: Colors.amber,
                      fontWeight: FontWeight.w300,
                      // TODO: Ganti Font Family
                    )),
                  Text("SR Lokasi Waktu", // TODO: sync ama data dari bmkg 
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      // TODO: Ganti Font Family
                    )),
                  Text("Tekan untuk melihat semua", // TODO: sync ama data dari bmkg 
                    style: TextStyle(
                      color: Colors.white,
                      // TODO: Ganti Font Family
                    )),
                ],)
              ),
            ),

            // Row Nomor HP
            NomorEmergency(),

            // Simulasi Gempa (Visibility onDefault OFF)
            GestureDetector(
              onTap: () => Text("tap"), // TODO: ganti isSiaga jadi true
              child: Container( // TODO: Kasih Dekorasi Merah
                child: Text(
                  "Simulasi Gempa", 
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    // TODO: Ganti Font Family
                  )
                )
              )
            ),

            // Logo
            // TODO: Masukin Logo Hope Finder
          ],
        )
      )
    );
  }
}
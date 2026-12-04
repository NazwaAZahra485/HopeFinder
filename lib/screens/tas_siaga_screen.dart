import 'package:flutter/material.dart';

class TasSiagaScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<TasSiagaScreen> createState() => _TasSiagaScreenState();
}

class _TasSiagaScreenState extends State<TasSiagaScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        //TODO: Tambahin back button
      ),
      body: Column(
        children: [
          // Page Name
          Text(
            "Tas Siap Siaga",
            style: TextStyle(
              color: Colors.amber,
              fontWeight: FontWeight.w300,
              fontFamily: "" //TODO: Ganti family
            )),

          // Progress Bar
          Text(
            "", //TODO: Sync udh masuk brp
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w300,
              fontFamily: "" //TODO: Ganti family
            )),
          // TODO: Tambahin progress bar

          // List Barang
          Column(
            children: [
              // TODO: toList semua barang
            ],
          ),
          progress
        ],
      )
    );
  }
}
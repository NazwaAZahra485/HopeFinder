import 'package:flutter/material.dart';

class SosScreen extends StatefulWidget {
  const SosScreen({super.key});

  @override
  State<SosScreen> createState() => _SosScreenState();
}

class _SosScreenState extends State<SosScreen> {
  bool flashlightIsOn = false;
  bool sirineIsOn = false;
  bool sosIsOn = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // TODO: Tambahin Backbutton
      ),
      body: Column( // TODO: Bikin tengah
      children: [
        // Page Name
        Text(
          "SOS, Senter & Sirine",
          style: TextStyle(
            color: Colors.amber,
            fontWeight: FontWeight.w300,
            // TODO: Ganti font family
          )
        ),

        // SOS Button nyalain morse code, looping ampe di tap lagi
        GestureDetector(
          onTap: () {
            setState(() {
              sosIsOn = !sosIsOn;
            });
            // TODO: Ngeluarin suara morse code sos (... --- ...)
          },
          child: Container( // TODO: Kasih Dekorasi bg kuning bikin bulet
            child: Text(
              "SOS", 
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                // TODO: Ganti Font Family
              )
            )
          ),
        ),

        // Morse Code bikin pake container or smth idk
        Row(),

        // Flashlight
        Container( // TODO: Dekorasi
          child: Row(
            children: [
              // Teks
              Text("Flashlight"),
              // Button
              GestureDetector(
                onTap: () {
                  setState(() {
                    flashlightIsOn = !flashlightIsOn;
                  });
                },
                child: Container(
                  color: flashlightIsOn ? Colors.amber : Colors.blueGrey,
                  child: flashlightIsOn ?
                    Text("ON", style: TextStyle(color: Colors.black)) : 
                    Text("OFF", style: TextStyle(color: Colors.white)),
                )
              )
            ],
          ),
        ),

        // Sirine
        Container( // TODO: Dekorasi
          child: Row(
            children: [
              // Teks
              Text("Sirine"),
              // Button
              GestureDetector(
                onTap: () {
                  setState(() {
                    sirineIsOn = !sirineIsOn;
                  });
                },
                child: Container(
                  color: sirineIsOn ? Colors.amber : Colors.blueGrey,
                  child: sirineIsOn ?
                    Text("ON", style: TextStyle(color: Colors.black)) : 
                    Text("OFF", style: TextStyle(color: Colors.white)),
                )
              )
            ],
          ),
        ),

        // Battery Now
        Text("Matikan Sirine untuk menghemat baterai"),

        // Matiin all
        GestureDetector(
          onTap:() {
            setState(() {
              sirineIsOn == false;
              flashlightIsOn == false;
              sosIsOn == false;
            });
          },
          child: Container(
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.all(Radius.circular(5))
            ),
            child: Text(
              "Hentikan", 
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                // TODO: Ganti Family
                )),
          ))
      ],
      ),
    );
  }
}
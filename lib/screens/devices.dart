import 'package:flutter/material.dart';

// Het Device-scherm. Stateless (voor nu)
class DeviceScreen extends StatelessWidget {
  const DeviceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Device', style: TextStyle(fontSize: 30),), // Titel in de balk bovenaan
        backgroundColor: Colors.lightGreenAccent,
      ),
      body: Center( // Zet de inhoud in het midden
        child: Column( // Onderdelen onder elkaar
          mainAxisAlignment: .center, // Verticaal gecentreerd
          children: [Padding(
        padding: EdgeInsets.all(16.0), // Ruimte rondom de inhoud
        child: Icon(Icons.devices, size: 80, color: Colors.indigoAccent,),), // Groot apparaat-icoon
        Padding(
          padding: EdgeInsets.only(bottom: 16.0), // Ruimte rondom de inhoud
          child: Text('No device connected', style: TextStyle(fontSize: 20,))),
            ElevatedButton( // Knop met schaduw
              onPressed: () {
                Navigator.pop(context); // Terug naar Home
              },
              child: Text('Back'),
            ),
          ],
        ),
      ),
    );
  }
}

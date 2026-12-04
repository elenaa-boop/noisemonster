import 'package:flutter/material.dart';
import 'devices.dart'; // Het Device scherm (waar de knop onderaan naartoe gaat)

// Het Home scherm. Stateless: het houdt zelf niets bij, de maximale dB komt van buiten.
class HomeScreen extends StatelessWidget {
  final String maxDb; // Maximale dB-waarde, doorgegeven vanuit main.dart
  const HomeScreen({super.key, required this.maxDb});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea( // Houdt de inhoud weg van de rand van de telefoon
            child: Padding(
                padding: EdgeInsets.all(16.0), // Ruimte rondom de inhoud
                child:Column( // Zet de onderdelen onder elkaar
                    children: <Widget>[
                      Text('Home', style: TextStyle(fontSize: 30),), // Titel bovenaan
                      Expanded(
                        flex: 2, // Krijgt 2 delen van de ruimte
                        child: MainInfo(maxDb: maxDb),), // Het monster en het invoerveld
                      Expanded(flex:1, child: PageEnd()) // Krijgt 1 deel: de Device knop
                    ]))));
  }
}

// Het hoofdgedeelte met het monster. Stateful, want het verandert (je typt een getal)
class MainInfo extends StatefulWidget {
  final String maxDb;

  const MainInfo({super.key, required this.maxDb});

  @override
  State<MainInfo> createState() => _MainInfoState();
}

class _MainInfoState extends State<MainInfo> {
  int _number = 0; // Het getal dat de gebruiker typte (0 als het veld leeg is)

// Kiest welk plaatje getoond wordt
  String _chooseImage() {
    final int max = int.tryParse(widget.maxDb) ?? 0; // Maximum van tekst naar getal)

    if (_number > max) {
      return 'assets/monsterangry.png'; // Boven het maximum: boos monster
    } else if (_number > max * 0.7) {
      return 'assets/monsterworried.png'; // Boven 70% van het maximum: worried monster
    } else {
      return 'assets/monster.png'; // Anders: normaal monster
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      // Blauwe afgeronde achtergrond
      decoration: BoxDecoration(color: Colors.indigoAccent, borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.only(bottom: 16), // Ruimte onder het blok
      alignment: Alignment.center,
      child: Column(
        children: <Widget>[
          Text(' '),
          Image.asset(_chooseImage(), // Toont het gekozen plaatje
            width: 250, height: 250, fit: BoxFit.cover, ),
          Container( // Witte afgeronde balk voor het invoerveld
            alignment: Alignment.center,
            width: 300,
            height: 80,
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16)),
            child: TextField(
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold,),
              textAlign: TextAlign.center,
              keyboardType: TextInputType.number, // Toont een cijfertoetsenbord
              textInputAction: TextInputAction.done, // Toets "klaar" op het toetsenbord
              onChanged: (value) {// Wordt uitgevoerd bij elke ingetypte cijfer
                setState(() {
                  _number = int.tryParse(value) ?? 0; // Getal opslaan (0 als leeg of geen getal)
                });
              },
              onSubmitted: (value) {
                FocusScope.of(context).unfocus();}, // Sluit het toetsenbord bij "klaar"
              decoration: const InputDecoration(
                border: InputBorder.none, // Haalt de standaard streep onderaan weg
                hintText: 'Write a number', // Grijze tekst als het veld leeg is
              ),
            ),
          ),
          Text('Max: ${widget.maxDb}', style: TextStyle(fontSize: 20),),],), // Toont het ingestelde maximum
    );
  }
}

// De groene knop onderaan die naar het Device-scherm gaat
class PageEnd extends StatelessWidget {
  const PageEnd({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.lightGreenAccent,
      borderRadius: BorderRadius.circular(16),
      child: InkWell( // Maakt het vlak aantikbaar
        onTap: () {
          Navigator.push( // Opent een nieuw scherm bovenop deze scherm
            context,
            MaterialPageRoute(builder: (context) => const DeviceScreen()),
          );
        },
        child: Container(
          alignment: Alignment.center,
          child: const Text('Device', style: TextStyle(fontSize: 20),),
        ),
      ),
    );
  }
}

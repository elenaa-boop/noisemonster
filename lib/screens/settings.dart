import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Nodig voor het filteren van invoer (alleen cijfers)
import '../main.dart'; // Hoofdbestand van de app

// Stateful, want het onthoudt welke optie gekozen is
class SettingsScreen extends StatefulWidget {
  final ValueChanged<String>? onSubmit; //Functie

  const SettingsScreen({super.key, this.onSubmit}); // Constructor met de functie

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}
class _SettingsScreenState extends State<SettingsScreen> {
  String? _selectedOption; // Gekozen optie (null = nog niets gekozen)
  final TextEditingController _customController = TextEditingController(); // Leest het eigen invoerveld

  @override
  void dispose() {
    _customController.dispose(); // Ruimt de controller op
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea( // Houdt de inhoud weg van de rand van de telefoon
        child: Padding(
          padding: const EdgeInsets.all(16.0), // Ruimte rondom
          child: RadioGroup<String>( // Een keuzerondje tegelijkertijd aan
            groupValue: _selectedOption, // De huidige keuze
            onChanged: (String? value) {
              setState(() {
                _selectedOption = value; // Nieuwe keuze opslaan en scherm opnieuw tekenen
              });
            },
            child: Column( // Onderdelen onder elkaar
              children: <Widget>[
                Text('Settings', style: TextStyle(fontSize: 30)),
                Text('Choose the max level of noise', style: TextStyle(fontSize: 20)),
                Expanded(child: Settings1()), // Optie 20 dB
                Expanded(child: Settings2()), // Optie 40 dB
                Expanded(child: Settings3()), // Optie 70 dB
                Expanded(child: Settings4( // Optie met eigen waarde
                  controller: _customController, // Geeft het invoerveld zijn controller
                  onTyped: () {
                    setState(() {
                      _selectedOption = 'custom'; // Kiest Custom zodra de gebruiker typt
                    });
                  },
                ),
                ),
                SizedBox(height: 16), // Lege ruimte
                // Submit knop staat hier zodat hij _selectedOption en widget.onSubmit kan lezen
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    textStyle:  TextStyle(fontSize: 20),
                  ),
                  onPressed: () {
                    if (_selectedOption == null) return; // Niets gekozen, dus stoppen
                    // Bij Custom: de getypte tekst. Anders: de vaste waarde van de optie.
                    final String value =
                    _selectedOption == 'custom' ? _customController.text : _selectedOption!;

                    if (value.isEmpty) return; // Custom-veld is leeg, dus stoppen
                    widget.onSubmit?.call(value); // Stuurt de waarde naar main.dart
                  },
                  child: Text('Submit'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

//1
// Keuze 1: 20 dB
class Settings1 extends StatelessWidget {
  const Settings1({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10.0, top: 5.0), // Ruimte boven en onder
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.indigoAccent,
        borderRadius: BorderRadius.circular(16), // Afgeronde hoeken
      ),
      child: const RadioListTile<String>( // Regel met keuzerondje
        title: Text(
          '20 dB',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          'Quiet room',
          style: TextStyle(fontSize: 14),
        ),
        value: '20', // Waarde die opgeslagen wordt bij deze keuze
      ),
    );}}

//2
// Keuze 2: 40 dB
class Settings2 extends StatelessWidget {
  const Settings2({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
            color: Colors.lightGreenAccent,
            borderRadius: BorderRadius.circular(16)),
        margin: const EdgeInsets.only(bottom: 10.0),
        child: const RadioListTile<String>(
            title: Text('40 dB',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold )),
            subtitle: Text('Whispering',
              style: TextStyle(fontSize: 14),
            ),
            value: '40')); // Waarde bij deze keuze
  }}


//3
// Keuze 3: 70 dB
class Settings3 extends StatelessWidget {
  const Settings3({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
            color: Colors.indigoAccent,
            borderRadius: BorderRadius.circular(16)),
        margin: const EdgeInsets.only(bottom: 10.0),
        child: const RadioListTile<String>(
            title: Text('70 dB', style:TextStyle(fontSize: 20, fontWeight: FontWeight.bold )),
            subtitle: Text('Talking', style: TextStyle(fontSize: 14)),
            value: '70')); // Waarde bij deze keuze
  }}

//4
// Keuze 4: eigen waarde invullen
class Settings4 extends StatelessWidget {
  final TextEditingController controller; // Leest wat de gebruiker typt
  final VoidCallback onTyped; // Wordt uitgevoerd als de gebruiker typt

  const Settings4({super.key, required this.controller, required this.onTyped});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
          color: Colors.lightGreenAccent,
          borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.only(bottom: 10.0),
      child: RadioListTile<String>(
        title: const Text('Custom',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        subtitle: CustomdB(controller: controller, onTyped: onTyped), // Geeft ze door aan het invoerveld
        value: 'custom', // Waarde die aangeeft dat de eigen waarde gekozen is
      ),
    );
  }
}

// Het invoerveld voor de eigen dB-waarde
class CustomdB extends StatelessWidget {
  final TextEditingController controller; // Bevat de getypte tekst
  final VoidCallback onTyped; // Vertelt het scherm dat er getypt wordt

  const CustomdB({super.key, required this.controller, required this.onTyped});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller, // Koppelt de controller aan het veld
      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
      textAlign: TextAlign.left,
      keyboardType: TextInputType.number, // Cijfertoetsenbord
      inputFormatters: [FilteringTextInputFormatter.digitsOnly], // Laat alleen cijfers toe
      textInputAction: TextInputAction.done, // Toets "klaar"
      onChanged: (_) => onTyped(), // Kiest Custom zodra er getypt wordt
      onSubmitted: (value) {
        FocusScope.of(context).unfocus(); // Sluit het toetsenbord
      },
      decoration: const InputDecoration(
        hintText: 'Enter a value', // Grijze tekst als het veld leeg is
      ),
    );
  }
}

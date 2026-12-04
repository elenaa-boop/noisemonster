import 'package:flutter/material.dart'; // Standaard Flutter-widgets (Material Design)

import 'screens/home.dart'; // Hoofdscherm
import 'screens/settings.dart'; // Instellingen (maximale dB)
import 'screens/statistics.dart'; // Statistieken

// Startpunt van de app
void main() {
  runApp(const NoiseMonsterApp());
}

// De hoofdwidget van de app (heeft zelf geen veranderende gegevens (stateless))
class NoiseMonsterApp extends StatelessWidget {
  const NoiseMonsterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Noise Monster App',
      debugShowCheckedModeBanner: false, // Verbergt het "DEBUG"-bandje
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.indigo), // Kleurenpalet
      ),
      home: const BottomNavigation(), // Eerste scherm: navigatie met 3 tabbladen
    );
  }
}


// Scherm met de navigatiebalk onderaan. Stateful, want het onthoudt gegevens.
class BottomNavigation extends StatefulWidget {
  const BottomNavigation({super.key});

  @override
  State<BottomNavigation> createState() =>
      _BottomNavigationState();
}

class _BottomNavigationState
    extends State<BottomNavigation> {
  int _selectedIndex = 0; // Active pagina: 0 = Home, 1 = Statistics, 2 = Settings
  String _maxDb = '200'; // Maximale dB-waarde (standaard 200)

  // Wordt uitgevoerd als je op een tabblad tikt
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index; // Onthoud het nieuwe tabblad en teken het scherm opnieuw
    });
  }
  @override
  Widget build(BuildContext context) {
    // De drie schermen, in dezelfde volgorde als de tabbladen
    final List<Widget> _widgetOptions = <Widget>[
      HomeScreen(maxDb: _maxDb), // Home krijgt de maximale dB-waarde
      const StatisticsScreen(),
      SettingsScreen(
        // Wordt aangeroepen als de gebruiker in Settings een waarde bevestigt
        onSubmit: (value) {
          setState(() {
            _maxDb = value; // Nieuwe maximale dB opslaan
            _selectedIndex = 0; // Goes back to Home tab
          });
        },
      ),
    ];
    //static const List<Widget> _widgetOptions = <Widget>[
    //  HomeScreen(),
    // StatisticsScreen(),
    // SettingsScreen(),
    //];
    return Scaffold(
      body: Center(child: _widgetOptions.elementAt(_selectedIndex)), // Toont het gekozen scherm
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart_outlined), label: 'Statistics'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
        currentIndex: _selectedIndex, // Markeert het actieve tabblad
        selectedItemColor: Colors.indigo,
        onTap: _onItemTapped, // Wat er gebeurt bij een tik
      ),
    );
  }
}


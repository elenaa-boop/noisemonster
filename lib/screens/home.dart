import 'package:flutter/material.dart';
import 'devices.dart';

class HomeScreen extends StatelessWidget {
  final String maxDb;
  const HomeScreen({super.key, required this.maxDb});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
        child: Padding(
            padding: EdgeInsets.all(16.0),
            child:Column(
            children: <Widget>[
              Text('Home', style: TextStyle(fontSize: 30),),
              Expanded(
                  flex: 2,
                  child: MainInfo(maxDb: maxDb),),
              Expanded(flex:1, child: PageEnd())
        ]))));
  }
}
class MainInfo extends StatefulWidget {
  final String maxDb;

  const MainInfo({super.key, required this.maxDb});

  @override
  State<MainInfo> createState() => _MainInfoState();
}

class _MainInfoState extends State<MainInfo> {
int _number = 0; // The number the user typed (0 when the field is empty)

// Chooses which picture to show.
String _chooseImage() {
final int max = int.tryParse(widget.maxDb) ?? 0; // Turn the max text into a number (0 if it fails)

if (_number > max) {
return 'assets/monsterangry.png'; // Above the max: picture 3
} else if (_number > max * 0.7) {
return 'assets/monsterworried.png'; // From 70% of the max up to the max: picture 2
} else {
return 'assets/monster.png'; // Below 70% of the max: picture 1
}
}

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: Colors.indigoAccent, borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.only(bottom: 16),
      alignment: Alignment.center,
      child: Column(
        children: <Widget>[
          Text(' '),
          Image.asset(_chooseImage(),
           width: 250, height: 250, fit: BoxFit.cover, ),
          Container(
              alignment: Alignment.center,
              width: 300,
              height: 80,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16)),
                          child: TextField(
                            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold,),
                            textAlign: TextAlign.center,
                            keyboardType: TextInputType.number,
                            textInputAction: TextInputAction.done,
onChanged: (value) {
// Runs every time the user types a digit
setState(() {
_number = int.tryParse(value) ?? 0; // Save the number (0 if empty or not a number)
});
},
                            onSubmitted: (value) {
                              FocusScope.of(context).unfocus();},
                            decoration: const InputDecoration(
                              border: InputBorder.none, // Убирает стандартную полоску снизу
                              hintText: 'Write a number',
                            ),
                          ),
                          ),
          Text('Max: ${widget.maxDb}', style: TextStyle(fontSize: 20),),],),);
  }
}
 class PageEnd extends StatelessWidget {
 const PageEnd({super.key});

@override
Widget build(BuildContext context) {
  return Material(
    color: Colors.lightGreenAccent,
    borderRadius: BorderRadius.circular(16),
    child: InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const DeviceScreen()),
        );
      },
      child: Container(
        alignment: Alignment.center,
        child: const Text('Device'),
      ),
    ),
  );
}
}

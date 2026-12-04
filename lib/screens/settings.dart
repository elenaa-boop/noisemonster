import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../main.dart';


class SettingsScreen extends StatefulWidget {
  final ValueChanged<String>? onSubmit; // Optional function, called when Submit is pressed

  const SettingsScreen({super.key, this.onSubmit}); // Constructor with the optional function

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}
class _SettingsScreenState extends State<SettingsScreen> {
  String? _selectedOption;
  final TextEditingController _customController = TextEditingController(); // Reads the custom text field

  @override
  void dispose() {
    _customController.dispose(); // Free the controller when the screen closes
    super.dispose();
  }

  @override
Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
          child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: RadioGroup<String>(
                  groupValue: _selectedOption,
                  onChanged: (String? value) {
                    setState(() {
                      _selectedOption = value;
                    });
                  },
                  child: Column(
                    children: <Widget>[
                      Text('Settings', style: TextStyle(fontSize: 30)),
                      Text('Choose the max level of noise', style: TextStyle(fontSize: 20)),
                      Expanded(child: Settings1()),
                      Expanded(child: Settings2()),
                      Expanded(child: Settings3()),
                      Expanded(child: Settings4(
                          controller: _customController, // Give the text field its controller
                          onTyped: () {
                            setState(() {
                              _selectedOption = 'custom'; // Select Custom when the user types
                            });
                          },
                        ),
                      ),
                      SizedBox(height: 16),
                      // Submit button placed directly here so it can read _selectedOption and widget.onSubmit
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          textStyle:  TextStyle(fontSize: 20),
                        ),
                        onPressed: () {
                          if (_selectedOption == null) return; // Nothing chosen, so stop
                          // If Custom is chosen, use the typed text. Otherwise use the preset value.
                          final String value =
                          _selectedOption == 'custom' ? _customController.text : _selectedOption!;

                          if (value.isEmpty) return; // Custom field is empty, so stop
                          widget.onSubmit?.call(value);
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
class Settings1 extends StatelessWidget {
const Settings1({super.key});

   @override
   Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10.0, top: 5.0),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.indigoAccent,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const RadioListTile<String>(
        title: Text(
          '20 dB',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          'Quiet room',
          style: TextStyle(fontSize: 14),
        ),
        value: '20',
      ),
    );}}

//2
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
              value: '40'));}}


//3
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
              value: '70'));}}

//4
class Settings4 extends StatelessWidget {
  final TextEditingController controller; // Reads what the user typed
  final VoidCallback onTyped; // Runs when the user types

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
        subtitle: CustomdB(controller: controller, onTyped: onTyped), // Pass them on
        value: 'custom', // Changed from 'Option 4'
      ),
    );
  }
}

class CustomdB extends StatelessWidget {
  final TextEditingController controller; // Holds the typed text
  final VoidCallback onTyped; // Tells the parent the user is typing

  const CustomdB({super.key, required this.controller, required this.onTyped});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller, // Connect the controller
      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
      textAlign: TextAlign.left,
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      textInputAction: TextInputAction.done,
      onChanged: (_) => onTyped(), // Select Custom when typing
      onSubmitted: (value) {
        FocusScope.of(context).unfocus();
      },
      decoration: const InputDecoration(
        hintText: 'Enter a value',
      ),
    );
  }
}

import 'package:flutter/material.dart';

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
        child:Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding:EdgeInsets.all(16),
              child: Text('Statistics', style: TextStyle(fontSize: 30)),
    )));
  }
}
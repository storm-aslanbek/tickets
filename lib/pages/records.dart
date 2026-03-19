import 'package:flutter/material.dart';

class AudioRecords extends StatefulWidget {
  const AudioRecords({super.key});

  @override
  State<AudioRecords> createState() => _AudioRecordsState();
}

class _AudioRecordsState extends State<AudioRecords> {
  @override
  Widget build(BuildContext context) {
    Text("Список событий", style:
    TextStyle
      (fontSize: 26, fontWeight: FontWeight.bold, color: Colors.orangeAccent));
    return const Placeholder();
  }
}

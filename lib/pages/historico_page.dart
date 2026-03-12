import 'package:flutter/material.dart';

class HistoricPage extends StatefulWidget {
  const HistoricPage({super.key, required this.hystoric});
  const List<String> historic;

  @override
  State<HistoricPage> createState() => HistoricPage();
}

class HistoricPage extends State<HistoricPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Histórico"),
        backgroundColor: Colors.pinkAccent,
      ),
    );
  }
}
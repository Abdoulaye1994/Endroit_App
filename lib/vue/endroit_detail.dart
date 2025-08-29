import 'package:flutter/material.dart';
import '../modele/endroit.dart';

class EndroitDetail extends StatelessWidget {
  final Endroit endroit;

  const EndroitDetail({super.key, required this.endroit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(endroit.nom),
      ),
      body: Center(
        child: Text(
          "Nom de l'endroit : ${endroit.nom}",
          style: const TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}

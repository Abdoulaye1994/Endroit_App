import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/endroits_utilisateurs.dart';

class AjoutEndroit extends ConsumerStatefulWidget {
  const AjoutEndroit({super.key});

  @override
  ConsumerState<AjoutEndroit> createState() => _AjoutEndroitState();
}

class _AjoutEndroitState extends ConsumerState<AjoutEndroit> {
  final _nomController = TextEditingController();

  void _enregistreEndroit() {
    final nom = _nomController.text.trim();
    if (nom.isEmpty) return;

    ref.read(endroitsProvider.notifier).ajoutEndroit(nom);
    Navigator.of(context).pop(); // Retour à la page précédente
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ajouter un nouvel endroit"),
      backgroundColor: Colors.amber,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _nomController,
              decoration: const InputDecoration(labelText: "Nom de l'endroit"),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _enregistreEndroit,
              icon: const Icon(Icons.add),
              label: const Text("Ajouter un nouveau endroit"),
                style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue, // Couleur de fond
                foregroundColor: Colors.white, // Couleur du texte et de l'icône
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),

            ),
          ],
        ),
      ),
    );
  }
}

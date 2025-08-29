import 'package:flutter/material.dart';
import '../modele/endroit.dart';
import '../vue/endroit_detail.dart';

class EndroitsList extends StatelessWidget {
  final List<Endroit> endroits;

  const EndroitsList({super.key, required this.endroits});

  @override
  Widget build(BuildContext context) {
    if (endroits.isEmpty) {
      return const Center(
        child: Text("Aucun endroit ajouté pour l’instant."),
      );
    }

    return ListView.builder(
      itemCount: endroits.length,
      itemBuilder: (ctx, index) {
        final endroit = endroits[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
          elevation: 3,
          child: ListTile(
            title: Text(endroit.nom),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (ctx) => EndroitDetail(endroit: endroit),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

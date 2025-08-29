import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../modele/endroit.dart';

class EndroitsUtilisateur extends StateNotifier<List<Endroit>> {
  EndroitsUtilisateur() : super(const []);

  void ajoutEndroit(String nom) {
    final nouvelEndroit = Endroit(nom: nom);
    state = [nouvelEndroit, ...state]; // On ajoute au début
  }
}

final endroitsProvider =
    StateNotifierProvider<EndroitsUtilisateur, List<Endroit>>(
  (ref) => EndroitsUtilisateur(),
);

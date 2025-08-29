import 'package:uuid/uuid.dart';

const uuid = Uuid();

class Endroit {
  final String id;
  final String nom;

  Endroit({required this.nom}) : id = uuid.v4();
}

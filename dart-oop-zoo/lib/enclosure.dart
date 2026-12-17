/// Enclosure HAS-A list of animals (Composition).
/// It also knows its own capacity, so it can refuse new animals when full.
/// Named + required parameters: Enclosure(name: '1', capacity: 5, animals: [...]).

import 'animal.dart';

class Enclosure {
  String name;
  int capacity;
  List<Animal> animals;
  Enclosure({ required this.name, required this.capacity, required this.animals});
}

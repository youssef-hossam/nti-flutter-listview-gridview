/// Zoo HAS-A list of enclosures (Composition).
/// addAnimal checks the capacity first, removeAnimal checks the animal exists,
/// displayAnimals prints one enclosure. The data and the rules live together here.

import 'animal.dart';
import 'enclosure.dart';

class Zoo {
  String name;
  // int capacity;
  // List<Animal> animals;
  List<Enclosure> enclosures;

  Zoo({
    required this.name,
    required this.enclosures,
    // required this.capacity,
    // required this.animals,
  });

  // Method to add an animal to the zoo

  void addAnimal(Enclosure enclosure, Animal animal) {
    if (enclosure.animals.length < enclosure.capacity) {
      enclosure.animals.add(animal);
      print("${animal.name} has been added to the zoo.");
    } else {
      print("Zoo is at full capacity. Cannot add ${animal.name}.");
    }
  }

  // Method to remove an animal from the zoo
  void removeAnimal(Animal animal) {
    if (enclosures.any((e) => e.animals.contains(animal))) {
      enclosures.forEach((e) => e.animals.remove(animal));
      print("${animal.name} has been removed from the zoo.");
    } else {
      print("${animal.name} is not in the zoo.");
    }
  }

  // Method to display all animals in the zoo
  void displayAnimals( Enclosure enclosure) {
    print("Animals in $name Zoo:");
    for (var animal in enclosure.animals ) {
      print("- ${animal.name}, Age: ${animal.age}");
    }
  }

  //
}

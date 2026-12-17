/// Entry point: we build Tanta Zoo with 3 enclosures,
/// hire a Manager and a Keeper, then the Manager adds an animal.
/// Run it with:  dart run lib/main.dart

import 'animal.dart';
import 'animal_gender.dart';
import 'enclosure.dart';
import 'keeper.dart';
import 'manager.dart';
import 'zoo.dart';

void main() {
  Zoo tantazoo = Zoo(name: 'Tanta', enclosures: [
    Enclosure(name: '1', capacity: 5, animals: [
      Animal('Simba', 10, AnimalGender.male),
      Animal('Nala', 8, AnimalGender.female),
      Animal('Mufasa', 12, AnimalGender.male),
      Animal('Scar', 9, AnimalGender.male),
    ]),
    Enclosure(name: '2', capacity: 5, animals: [
      Animal('Timon', 5, AnimalGender.male),
      Animal('Pumbaa', 6, AnimalGender.male),
      Animal('Rafiki', 7, AnimalGender.male),
      Animal('Zazu', 4, AnimalGender.male),
    ]),
    Enclosure(name: '3', capacity: 5, animals: [
      Animal('Kovu', 3, AnimalGender.male),
      Animal('Kiara', 2, AnimalGender.female),
      Animal('Vitani', 4, AnimalGender.female),
      Animal('Nuka', 1, AnimalGender.male),
    ]),
  ]);

  Manager mortadaaaManasour = Manager(name: 'Motadaaa Manasour');
  Keeper sayed = Keeper(name: 'Sayed');

  mortadaaaManasour.addAnimalToZoo(
      tantazoo,
      Enclosure(name: '3', capacity: 5, animals: [
        Animal('Kovu', 3, AnimalGender.male),
        Animal('Kiara', 2, AnimalGender.female),
        Animal('Vitani', 4, AnimalGender.female),
        Animal('Nuka', 1, AnimalGender.male),
      ]),
      Animal('Nala', 8, AnimalGender.female));
// vet => Eyad,
}

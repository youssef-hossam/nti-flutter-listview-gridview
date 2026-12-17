/// Animal = a Class (blueprint).
/// Attributes: name, age, gender (its state).
/// Method: makeSound() (its behavior).
/// The constructor Animal(this.name, this.age, this.gender) uses positional parameters.

import 'animal_gender.dart';

class Animal {
  String name;
  int age;
  AnimalGender gender;

  Animal(this.name, this.age, this.gender);

  void makeSound() {
    print("Animal makes a sound");
  }
}

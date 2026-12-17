# Dart OOP · Zoo System (Sessions 1–2)

This is the code from the NTI Flutter 2026 course, sessions 1 and 2. It is pure Dart with no Flutter: we used it to move from "variables and functions" to **thinking in objects**.

## The story

Tanta Zoo has **enclosures**, each enclosure has **animals**, and the zoo has **employees**: a manager, a keeper and a vet. Every noun became a class, and every verb became a method:

| Real life | Code |
|---|---|
| The zoo has enclosures | `Zoo` **has-a** `List<Enclosure>` |
| An enclosure has animals and a capacity | `Enclosure` **has-a** `List<Animal>` + `capacity` |
| A manager and a keeper are employees | `Manager` / `Keeper` **is-a** `Employee` |
| "Employee" alone isn't a real job | `abstract class Employee` |
| Nobody can set a negative salary | private `_salary` + getter + validating setter |
| Male / female, manager / keeper / vet | `enum AnimalGender`, `enum EmployeeType` |

## Files

| File | Concept |
|---|---|
| `lib/animal.dart` | Class, attributes, method, positional constructor |
| `lib/animal_gender.dart`, `lib/animal_types.dart` | `enum` |
| `lib/employee.dart` | **Abstraction** (`abstract class`) + **Encapsulation** (private field, getter, setter) |
| `lib/employee_types.dart` | `enum` for jobs |
| `lib/manager.dart`, `lib/keeper.dart` | **Inheritance** (`extends`, `super(...)`) |
| `lib/enclosure.dart`, `lib/zoo.dart` | **Composition** (has-a), named `required` parameters, rules inside the object |
| `lib/main.dart` | Builds Tanta Zoo and runs the scenario |
| `docs/Zoo_Code_Walkthrough.html` | Step-by-step walkthrough of the code (open it in a browser) |

## How to run

```bash
cd dart-oop-zoo
dart run lib/main.dart
```

## The 4 pillars in this code

- **Encapsulation:** `Employee._salary` is private. You read it through `salary` (getter) and change it through `salary = ...` (setter), which refuses values ≤ 0.
- **Abstraction:** `Employee` is abstract. It describes what every employee has, but you can only create real jobs (`Manager`, `Keeper`).
- **Inheritance:** `Manager extends Employee` and `Keeper extends Employee`. They get `name`, `salary` and `employeeType` for free and add their own methods.
- **Polymorphism (next step):** give `Employee` an abstract `work()` method, then let each job do it its own way. A `List<Employee>` can call `work()` on everyone without asking "who are you?".

## 💪 Challenges

1. Add a `Vet` class that **is-a** `Employee` with a `checkAnimal(Animal animal)` method.
2. Give `Animal` an `AnimalType` (from `animal_types.dart`) and print it in `displayAnimals`.
3. Make `makeSound()` different for a `Lion` and a `Bird` that extend `Animal` (polymorphism).
4. `Zoo.addAnimal` currently allows the same animal twice. Fix it.
5. Rename `EmployeeType.Manager` to `manager` (Dart style: enum values in lowerCamelCase).

Made with 💙 by Youssef Hadwa · Timor for the NTI Flutter 2026 course.

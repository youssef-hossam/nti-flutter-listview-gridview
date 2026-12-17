/// Keeper IS-A Employee (Inheritance).
/// super(employeeType: ...) fills the parent's part of the object,
/// so a Keeper is always created with the right job type.

import 'animal.dart';
import 'employee.dart';
import 'employee_types.dart';

class Keeper extends Employee {
  Keeper({required super.name}) : super(employeeType: EmployeeType.keeper);

  feedAnimal(Animal animal) {
    print("${animal.name} has been fed.");
  }
}

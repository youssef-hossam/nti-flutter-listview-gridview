/// Manager IS-A Employee (Inheritance) with extra powers:
/// - setEmployeeSalary(): goes through the salary SETTER, so invalid values are rejected.
/// - addAnimalToZoo(): the manager asks the zoo to add the animal;
///   the zoo itself decides if there's room (each object does its own job).

import 'animal.dart';
import 'employee.dart';
import 'enclosure.dart';
import 'zoo.dart';
import 'employee_types.dart';

class Manager extends Employee {
  Manager({required super.name}) : super(employeeType: EmployeeType.Manager);

// Method to set the salary of an employee
  void setEmployeeSalary(Employee employee, double salary) {
    employee.salary = salary;
    print("${employee.name}'s salary has been set to \$${salary}.");
  }

// add animal to the zoo
  addAnimalToZoo(Zoo zoo, Enclosure enclosure, Animal animal) {
    zoo.addAnimal(enclosure, animal);
  }
}

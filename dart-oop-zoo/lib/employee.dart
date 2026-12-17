/// Employee is ABSTRACT: there is no "employee" in real life, only a manager,
/// a vet or a keeper. So we can't create Employee(...) directly.
///
/// Encapsulation: _salary is PRIVATE (starts with _).
/// - getter `salary`: anyone can READ it.
/// - setter `salary`: changes it ONLY if the value is valid (> 0).

import 'employee_types.dart';

abstract class Employee {
  String name;
  double _salary = 0;
  final EmployeeType employeeType;

  Employee({
    required this.name,
    required this.employeeType,
  });

  double get salary => _salary;

  set salary(double value) {
    if (value <= 0) return;
    _salary = value;
  }
}

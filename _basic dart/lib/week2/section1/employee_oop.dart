class Employee {
  Employee({required this.name, required this.id, required this.gender}) {
    availableVacations = 15;
    availablePermissionHours = 20;
    actualSalary = salary;
  }
  String name;
  String id;
  String gender;
  late int availableVacations;
  late int availablePermissionHours;
  late double actualSalary;

  static double salary = 1500;
  static double deductionPerDay = 85.5;
  static double deductionPHour = 15.5;
  void view() {
    print("ID: $id");
    print("Name: $id");
    print("Actual Salary: $actualSalary");
  }

  void viewDetaild() {
    view();
    print("Gender: $gender");
    print("Available Vacations: $availableVacations");
    print("Available Permission Hours: $availablePermissionHours");
  }

  void takeVaction(int numOfDays) {
    availableVacations -= numOfDays;
    if (availableVacations < 0) {
      double deduction = availableVacations * deductionPerDay;
      actualSalary += deduction;
    }
  }

  void takePermissionHours(int numOfHours) {
    if (availablePermissionHours < 0) {
      double deduction = availablePermissionHours * deductionPHour;
      actualSalary += deduction;
    }
  }

  void main() {
    Employee mostafa = Employee(name: 'mostafa', id: '1', gender: 'Male');
    mostafa.view();
    print('-------------------------');
    mostafa.takeVaction(16);
    print('-------------------------');
    mostafa.view();
  }
}

class Developer {
  int id;
  String name;
  int age;
  double salary;
  String framwork;
  Developer({
    required this.id,
    required this.name,
    required this.age,
    required this.salary,
    required this.framwork,
  });
  void view() {
    print("Id: $id");
    print("Name: $name");
     print("Age: $age");
     


  }
}

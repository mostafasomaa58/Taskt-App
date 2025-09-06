
class Person {
  String name;
  String address;
  
  Person(this.name, this.address);
  
  @override
  String toString() {
    return '$name($address)';
  }
}

class Student extends Person {
  int numCourses;
  List<String> courses;
  List<int> grades;
  
  Student(String name, String address) 
      : numCourses = 0,
        courses = [],
        grades = [],
        super(name, address);
  
  void addCourseGrade(String course, int grade) {
    courses.add(course);
    grades.add(grade);
    numCourses++;
  }
  
  void printGrades() {
    for (int i = 0; i < numCourses; i++) {
      print('${courses[i]}: ${grades[i]}');
    }
  }
  
  double getAverageGrade() {
    if (numCourses == 0) return 0.0;
    
    int sum = 0;
    for (int grade in grades) {
      sum += grade;
    }
    return sum / numCourses;
  }
}

class Teacher extends Person {
  int numCourses;
  List<String> courses;
  
  Teacher(String name, String address)
      : numCourses = 0,
        courses = [],
        super(name, address);
  
  bool addCourse(String course) {
    if (courses.contains(course)) {
      return false;
    }
    courses.add(course);
    numCourses++;
    return true;
  }
  
  bool removeCourse(String course) {
    if (!courses.contains(course)) {
      return false;
    }
    courses.remove(course);
    numCourses--;
    return true;
  }
}

void main() {
  Student student = Student('Mostafa', 'Toukh');
  student.addCourseGrade('Intro to Information System ', 90);
  student.addCourseGrade('Math', 78);
  student.addCourseGrade('Data Structure', 85);
  print('Student: ${student.toString()}');
  print('Grades:');
  student.printGrades();
  print('Average grade: ${student.getAverageGrade()}');
  
  print('------------------------------------------------------------');

  Teacher teacher = Teacher('Mhmd Wahid', ' Cairo');
  print('Teacher: ${teacher.toString()}');
  print('Add Data Structure course: ${teacher.addCourse('Data Structure')}');
  print('Add Math course: ${teacher.addCourse('Math')}');
  print('Remove Intro to Information System course: ${teacher.removeCourse('Intro to Information System')}');
  print('Remove Math course: ${teacher.removeCourse('Math')}');
}
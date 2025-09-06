void main() {
  int studentNumber = 3;
  List<int> studentScore = [85, 65, 92];
  int best = 100;
  
  for (int i = 0; i < studentNumber; i++) {
    String grade;
    
    if (studentScore[i] >= best - 20) {
      grade = 'A';
    } else if (studentScore[i] >= best - 30) {
      grade = 'B';
    } else if (studentScore[i] >= best - 40) {
      grade = 'C';
    } else if (studentScore[i] >= best - 50) {
      grade = 'D';
    } else {
      grade = 'F';
    }
    
    print('Student ${i+1} score is ${studentScore[i]} and grade is $grade');
  }
}
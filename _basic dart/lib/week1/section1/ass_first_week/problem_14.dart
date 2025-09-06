import 'dart:io';

void main() {
  int positive = 0;
  int negative = 0;
  int zero = 0;
  print("How many numbers? ");
  int input = int.parse(stdin.readLineSync()!);
  print("Numbers:");
  for (int i = 0; i < input; i++) {
    int numbers = int.parse(stdin.readLineSync()!);
    if (numbers > 0) {
      positive++;
    } else if (numbers < 0) {
      negative++;
    } else {
      zero++;
    }
  }
  print(
    "You entered $positive positive numbers, $negative negative, and $zero zero",
  );
}

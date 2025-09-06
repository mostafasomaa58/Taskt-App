void main() {
  int input = 6;int count = 0;int currentNumber = 1; int sum = 0;
  print("The odd numbers are: ");
  while (count < input) {
    print(currentNumber);
    sum += currentNumber;
    currentNumber += 2;
    count++;
  }

  print("The sum is: $sum");
}

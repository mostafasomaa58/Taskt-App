void main() {
  int input = 8752;
  int reversed = 0;
  int number = input.abs();
  
  while (number > 0) {
    int digit = number % 10;
    reversed = reversed * 10 + digit;
    number ~/= 10;
  }
  
  if (input < 0) {
    reversed = -reversed;
  }
  
  print(reversed);
}
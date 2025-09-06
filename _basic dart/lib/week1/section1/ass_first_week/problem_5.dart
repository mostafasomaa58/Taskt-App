void main() {
  int num1 = 4, num2 = 8, num3 = 2;

  int max =  (num1 > num2) ? (num1 > num3 ? num1 : num3) : (num2 > num3 ? num2 : num3);

  int min =  (num1 < num2) ? (num1 < num3 ? num1 : num3) : (num2 < num3 ? num2 : num3);
  print('Max: $max');
  print('Min: $min');
}

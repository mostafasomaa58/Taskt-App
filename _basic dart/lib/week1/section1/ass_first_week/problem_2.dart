void main() {
  double num1 = 9.1, num2 = 3.8, num3 = 7.2;
  double big, mid, small;
  
  if (num1 > num2 && num1 > num3) {
    big = num1;
    if (num2 > num3) {
      mid = num2;
      small = num3;
    } else {
      mid = num3;
      small = num2;
    }
  } else if (num2 > num1 && num2 > num3) {
    big = num2;
    if (num1 > num3) {
      mid = num1;
      small = num3;
    } else {
      mid = num3;
      small = num1;
    }
  } else {
    big = num3;
    if (num2 > num1) {
      mid = num2;
      small = num1;
    } else {
      mid = num1;
      small = num2;
    }
  }
  
  print('$small $mid $big');
}
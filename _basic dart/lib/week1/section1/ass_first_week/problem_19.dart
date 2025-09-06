void main() {
  List<int> array = [2, 5, 4, 7];
  int value = 10;
  bool flag = false;
  for (int i = 0; i < array.length; i++) {
    if (value == array[i]) {
      flag = true;
    }
  }
  if (flag) {
    print("Yes");
  } else {
    print("No");
  }
}

void main() {
  List<int> array = [3, 6, 8, 1, 4];
  int sum = 0;
  for (int i = 0; i < array.length; i++) {
    if (array[i] % 2 == 0) {
      sum += array[i];
    }
  }
  print(sum);
}

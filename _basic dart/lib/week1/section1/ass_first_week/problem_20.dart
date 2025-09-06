void main() {
  List<int> array = [2, 5, 4, 7];
  double average = 0;
  int sum = 0;
  for (int i = 0; i < array.length; i++) {
    sum += array[i];
  }
  average = sum / array.length;
  print(average);
}

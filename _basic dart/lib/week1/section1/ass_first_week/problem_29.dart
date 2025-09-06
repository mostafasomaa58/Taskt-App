void main() {
  List<int> array = [2, 5, 2, 8, 2, 1];
  int count = 0;
  for (int i = 0; i < array.length; i++) {
    if (array[i] == 2) {
      count++;
    }      

  }
  print(count);
}

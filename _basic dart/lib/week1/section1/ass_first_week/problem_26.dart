void main() {
  List<int> numbers = [4, 4, 7, 2, 7, 9, 2, 1, 9, 4];
  List<int> distinctNumbers = [];
  
  for (int num in numbers) {
    if (!distinctNumbers.contains(num)) {
      distinctNumbers.add(num);
    }
  }
  
  distinctNumbers.sort();
  print('Distinct count: ${distinctNumbers.length}');
  print('Distinct numbers: $distinctNumbers');
}
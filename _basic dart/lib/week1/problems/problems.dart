void main() {
  final numbers = [5, 4, 17, 8, 13];
  final largest = numbers.reduce((a, b) => a > b ? a : b);
  print(largest);
}

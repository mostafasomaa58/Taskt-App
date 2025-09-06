void main() {
  String result = '';
  for (int num = 100; num <= 1000; num++) {
    if (num % 30 == 0) {
      result += '$num '; 
    }
  }
  print(result.trim()); 
}
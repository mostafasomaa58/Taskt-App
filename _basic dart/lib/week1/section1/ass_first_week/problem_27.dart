void main() {
  List<int> array = [6, 1, 9, 3];
  int min = array[0]; 
  
  for (int i = 1; i < array.length; i++) {
    if (array[i] < min) {
      min = array[i];
    }
  }
  
  print(min); 
}
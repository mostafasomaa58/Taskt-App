void main() {
  List<int> array = [6, 7, 10, 8, 3];
  int smallestElement = array[0];
  int secondSmallestElement = array[1];
  if (secondSmallestElement < smallestElement) {
    int temp = smallestElement;
    smallestElement = secondSmallestElement;
    secondSmallestElement = temp;
  }
  for (int i = 0; i < array.length; i++) {
    if (array[i] < smallestElement) {
      secondSmallestElement = smallestElement;
      smallestElement = array[i];
    } else if (array[i] < secondSmallestElement && array[i] != smallestElement) {
      secondSmallestElement = array[i];
    }
  }
     print(secondSmallestElement);

}
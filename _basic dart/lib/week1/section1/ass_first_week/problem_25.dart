void main() {
  List<int> array = [10, 6, 4, 8, -1];
  double average = 0;
  int sum = 0;
  int count = 0;
  for (int i = 0; i < array.length; i++) {
    if (array[i] > 0) {
      sum += array[i];
      count++;
    }
  }
  average = sum / count;
  int aboveAverage = 0, belowAverage = 0, equalAverage = 0;
  for (int i = 0; i < array.length; i++) {
    if (array[i] > average) {
      aboveAverage++;
    } else if (array[i] < average && array[i]>0) {
      belowAverage++;
    } else if(array[i] == average ){
      equalAverage++;
    }
  }
  print('Above average: $aboveAverage, Below average: $belowAverage, Equal average: $equalAverage');
}

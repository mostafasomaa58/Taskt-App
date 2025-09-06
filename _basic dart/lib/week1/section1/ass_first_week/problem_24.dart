void main() {
  List<int> array = [1, 2, 3, 3, 6, 7, 7, 9, 10];
  int count = 0;
  for (int i = 0; i < array.length; i++) {
    if (array[i] == array[i + 1]) {
      count++;
      print(array[i]);
      print("occurs $count times,");
      count = 0;
    }
  } ///معرفتش اكملها يا هندسه مش عارف اعمل زي بوينتر يمسك كل رقم يشوفو اتكرر كام مره  
}

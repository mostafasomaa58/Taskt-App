class Holiday {
  String name;
  int day;
  String month;
  
  
  Holiday(this.name, this.day, this.month);
  
  static bool inSameMonth(Holiday holiday1, Holiday holiday2) {
    return holiday1.month.toLowerCase() == holiday2.month.toLowerCase();
  }
  
  static double avgDate(List<Holiday> holidays) {
    if (holidays.isEmpty) return 0.0;
    
    int total = 0;
    for (var holiday in holidays) {
      total += holiday.day;
    }
    
    return total / holidays.length;
  }
}


void main() {
  Holiday independenceDay = Holiday("Independence Day", 4, "July");
  print("Holiday created: ${independenceDay.name} on ${independenceDay.month} ${independenceDay.day}");
  
  
  Holiday christmas = Holiday("Christmas", 25, "December");
  Holiday newYear = Holiday("New Year", 1, "January");
  Holiday thanksgiving = Holiday("Thanksgiving", 28, "November");
  Holiday anotherJulyHoliday = Holiday("Summer Holiday", 15, "July");
  

  print("\nTesting inSameMonth method:");
  print("Independence Day and Christmas same month? ${Holiday.inSameMonth(independenceDay, christmas)}");
  print("Independence Day and Summer Holiday same month? ${Holiday.inSameMonth(independenceDay, anotherJulyHoliday)}");

  List<Holiday> holidayList = [independenceDay, christmas, newYear, thanksgiving, anotherJulyHoliday];
  double averageDay = Holiday.avgDate(holidayList);
  print("\nTesting avgDate method:");
  print("Average day of all holidays: ${averageDay.toStringAsFixed(2)}");
  

  List<Holiday> julyHolidays = [independenceDay, anotherJulyHoliday];
  double julyAverage = Holiday.avgDate(julyHolidays);
  print("Average day of July holidays: ${julyAverage.toStringAsFixed(2)}");
}
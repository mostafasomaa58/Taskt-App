abstract class Shape {
  String color;
  Shape(this.color);
  double getArea();

  @override
  String toString() {
    return 'Shape(color: $color, area: ${getArea().toStringAsFixed(2)})';
  }
}

class Rectangle extends Shape {
  int length;
  int width;
  
  Rectangle(String color, this.length, this.width) : super(color);
  
  @override
  double getArea() {
    return (length * width).toDouble();
  }
  
  @override
  String toString() {
    return 'Rectangle(color: $color, length: $length, width: $width, area: ${getArea().toStringAsFixed(2)})';
  }
}


class Triangle extends Shape {
  int base;
  int height;
  
  Triangle(String color, this.base, this.height) : super(color);
  
  @override
  double getArea() {
    return (base * height) / 2.0;
  }
  
  @override
  String toString() {
    return 'Triangle(color: $color, base: $base, height: $height, area: ${getArea().toStringAsFixed(2)})';
  }
}

class Circle extends Shape {
  int radius;
  
  Circle(String color, this.radius) : super(color);
  
  @override
  double getArea() {
    return 3.14159 * radius * radius;
  }
  
  @override
  String toString() {
    return 'Circle(color: $color, radius: $radius, area: ${getArea().toStringAsFixed(2)})';
  }
}

void main() {

  List<Shape> shapes = [
    Rectangle('red', 10, 5),
    Triangle('blue', 6, 8),
    Circle('green', 7),
    Rectangle('yellow', 15, 3),
    Triangle('purple', 4, 10),
  ];
  
  print('All Shapes:');
  print('=' * 50);
  

  for (var shape in shapes) {
    print(shape.toString());
    print('Area: ${shape.getArea().toStringAsFixed(2)}');
    print('-------------------------------------');
  }
  
double totalArea = 0;
  for (var shape in shapes) {
    totalArea += shape.getArea();
  }
  
  print('\nTotal area of all shapes: ${totalArea.toStringAsFixed(2)}');

  print('\n' + '=' * 50);
  print('Individual Shape Examples:');
  print('=' * 50);
  
  Rectangle rectangle = Rectangle('red', 10, 20);
  Triangle triangle = Triangle('blue', 5, 12);
  
  print('Rectangle: $rectangle');
  print('Triangle: $triangle');

  print('\nTesting polymorphic behavior:');
  Shape shape1 = Rectangle('orange', 8, 6);
  Shape shape2 = Triangle('pink', 3, 9);
  
  print('Shape 1 (Rectangle via Shape reference): ${shape1.getArea().toStringAsFixed(2)}');
  print('Shape 2 (Triangle via Shape reference): ${shape2.getArea().toStringAsFixed(2)}');
}
// GeometricObject class
class GeometricObject {
  String color;
  bool filled;
  
  GeometricObject() : color = "white", filled = false;
  
  GeometricObject.withProperties(this.color, this.filled);
  
  
  @override
  String toString() {
    return "GeometricObject: color = $color, filled = $filled";
  }
}


class Triangle extends GeometricObject {
  double side1;
  double side2;
  double side3;
  
  
  Triangle() : side1 = 1.0, side2 = 1.0, side3 = 1.0;
  
  Triangle.withSides(this.side1, this.side2, this.side3);
  
  Triangle.withProperties(double s1, double s2, double s3, String color, bool filled) 
      : side1 = s1, side2 = s2, side3 = s3 {
    this.color = color;
    this.filled = filled;
  }
  
  double getArea() {
    double s = getPerimeter() / 2;
    return double.parse((s * (s - side1) * (s - side2) * (s - side3)).toStringAsFixed(2));
  }
  
  
  double getPerimeter() {
    return side1 + side2 + side3;
  }
  

  @override
  String toString() {
    return "Triangle: side1 = $side1, side2 = $side2, side3 = $side3, ${super.toString()}";
  }
}


class Rectangle extends GeometricObject {
  double height;
  double width;
  

  Rectangle() : height = 1.0, width = 1.0;
  

  Rectangle.withDimensions(this.width, this.height);
  
 
  Rectangle.withProperties(double width, double height, String color, bool filled) 
      : this.width = width, this.height = height {
    this.color = color;
    this.filled = filled;
  }
  
  
  double getArea() {
    return width * height;
  }
  
  double getPerimeter() {
    return 2 * (width + height);
  }
  
  
  @override
  String toString() {
    return "Rectangle: height = $height, width = $width, ${super.toString()}";
  }
}


void main() {
 
  GeometricObject g1 = GeometricObject();
  GeometricObject g2 = GeometricObject.withProperties("blue", true);
  print(g1);
  print(g2);
  
  Triangle triangle1 = Triangle();
  Triangle triangle2 = Triangle.withSides(3.0, 4.0, 5.0);
  Triangle triangle3 = Triangle.withProperties(5.0, 6.0, 7.0, "green", true);
  
  print(triangle1);
  print("Area: ${triangle1.getArea()}, Perimeter: ${triangle1.getPerimeter()}");
  
  print(triangle2);
  print("Area: ${triangle2.getArea()}, Perimeter: ${triangle2.getPerimeter()}");
  
  print(triangle3);
  print("Area: ${triangle3.getArea()}, Perimeter: ${triangle3.getPerimeter()}");
  
  Rectangle rectangle1 = Rectangle();
  Rectangle rectangle2 = Rectangle.withDimensions(4.0, 6.0);
  Rectangle rectangle3 = Rectangle.withProperties(3.0, 5.0, "red", false);
  
  print(rectangle1);
  print("Area: ${rectangle1.getArea()}, Perimeter: ${rectangle1.getPerimeter()}");
  
  print(rectangle2);
  print("Area: ${rectangle2.getArea()}, Perimeter: ${rectangle2.getPerimeter()}");
  
  print(rectangle3);
  print("Area: ${rectangle3.getArea()}, Perimeter: ${rectangle3.getPerimeter()}");
}
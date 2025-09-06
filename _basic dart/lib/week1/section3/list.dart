/*void main() {
  List<int> array = [1, 2, 3, 4, 5, 7];
  searchIndex(array);
}

searchIndex(List<int> array int sear
  int searchNumber = 7;
  bool flag = false;
  for (int i = 0; i < array.length; i++) {
    if (array(i)==searchNumber)
      print(i);
    }
  }*/
//typedef Student = Map<String, dynamic>;
import 'dart:io';

typedef Book = Map<String, dynamic>;
typedef Reader = Map<String, dynamic>;
List<Book> books = [
  {
    'id': 1,
    'title': 'clean code',
    'author': 'Robert C.Martin',
    'is Availablr': true,
  },
  {
    'id': 2,
    'title': 'The Pragmatic Programmer',
    'author': 'Andraw Hunt',
    'is Availablr': true,
  },
  {'id': 1, 'title': 'Live Code', 'author': 'Mohamed', 'is Availablr': true},
];
List<Reader> reader = [
  {
    'id': 1,
    'name': 'Mostafa',
    'id': 2,
    'name': 'Mohamed',
    'id': 3,
    'name': 'Ali',
  },
];
createBook(){

}
addBook(){

}
deleteBook(){


}

 
void menu() {
  print('\n======== Library Menu======');
  print('1. Add Book');
  print('2. Delete Book');
  print('3. Add Reader');
  print('4. Borrow Book');
  print('5. Return Book');
  print('6. Show Available Books');
  print("7. Show Borrowed 's Books");
  print("8. Show Reader's Books");
  print('9. Exit');
}

void main() {
  
  }



  // search about<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<set>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
  // search about<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<list class in dart>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>

  /*  String text = 'dart dart flutter dart flutter';
  List<String> words= text.split('');
  Map<String ,int> output={};
  for(String val in words){
    if(){
  
  

    }
    
  }


    Map<int, String> mapVar = {0: 'mostafa', 1: 'somaa'};
  print(mapVar);

  List<String> numbers = ['1', '2', '3', '4'];
  List<int> arrayInt = numbers.map<int>(mapBuilder).toList();
  print(arrayInt);
}

int mapBuilder(String value) {
  int nal = int.parse(value);
  return nal + 1;*/

/*
// Book class to represent a book
class Book {
  final String title;
  final String author;
  final String isbn;
  final int year;
  bool isAvailable;

  Book({
    required this.title,
    required this.author,
    required this.isbn,
    required this.year,
    this.isAvailable = true,
  });
}

// Library management system
class Library {
  final List<Book> _books = [];

  /// Creates a new book and returns it
  Book createBook({
    required String title,
    required String author,
    required String isbn,
    required int year,
  }) {
    return Book(
      title: title,
      author: author,
      isbn: isbn,
      year: year,
    );
  }

  /// Adds a book to the library
  void addBook(Book book) {
    _books.add(book);
  }

  /// Deletes a book from the library by ISBN
  bool deleteBook(String isbn) {
    final initialLength = _books.length;
    _books.removeWhere((book) => book.isbn == isbn);
    return _books.length < initialLength;
  }

  /// Gets all books in the library
  List<Book> get allBooks => List.unmodifiable(_books);
}
*/
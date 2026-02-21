class ApiConstants {
  static const String baseUrl = 'https://onedev-academy.github.io/onedev-demo-api/';
  static const String booksEndpoint = 'books';
  static const String bookDetailsEndpoint = 'books';
  
  static String getBooksUrl() => '$baseUrl$booksEndpoint';
  static String getBookDetailsUrl(int id) => '$baseUrl$bookDetailsEndpoint/$id';
}

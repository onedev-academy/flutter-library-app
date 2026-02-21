class BookListEntity {
  final int id;
  final String title;
  final String author;
  final String type;
  final String description;
  final double price;
  final double rating;
  final String image;

  const BookListEntity({
    required this.id,
    required this.title,
    required this.author,
    required this.type,
    required this.description,
    required this.price,
    required this.rating,
    required this.image,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BookListEntity &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}

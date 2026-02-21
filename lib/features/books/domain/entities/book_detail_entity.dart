class BookDetailEntity {
  final int id;
  final String title;
  final String author;
  final String description;
  final double rating;
  final String image;

  const BookDetailEntity({
    required this.id,
    required this.title,
    required this.author,
    required this.description,
    required this.rating,
    required this.image,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BookDetailEntity &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}

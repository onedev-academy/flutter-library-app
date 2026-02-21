import 'package:json_annotation/json_annotation.dart';

part 'book_list_model.g.dart';

@JsonSerializable()
class BookListModel {
  final int id;
  final String title;
  final String author;
  final String type;
  final String description;
  final double price;
  final double rating;
  final String image;

  const BookListModel({
    required this.id,
    required this.title,
    required this.author,
    required this.type,
    required this.description,
    required this.price,
    required this.rating,
    required this.image,
  });

  factory BookListModel.fromJson(Map<String, dynamic> json) =>
      _$BookListModelFromJson(json);

  Map<String, dynamic> toJson() => _$BookListModelToJson(this);
}

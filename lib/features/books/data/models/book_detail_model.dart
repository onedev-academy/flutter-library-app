import 'package:json_annotation/json_annotation.dart';

part 'book_detail_model.g.dart';

@JsonSerializable()
class BookDetailModel {
  final int id;
  final String title;
  final String author;
  final String description;
  final double rating;
  final String image;

  const BookDetailModel({
    required this.id,
    required this.title,
    required this.author,
    required this.description,
    required this.rating,
    required this.image,
  });

  factory BookDetailModel.fromJson(Map<String, dynamic> json) =>
      _$BookDetailModelFromJson(json);

  Map<String, dynamic> toJson() => _$BookDetailModelToJson(this);
}

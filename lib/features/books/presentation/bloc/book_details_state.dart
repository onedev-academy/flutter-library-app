import 'package:equatable/equatable.dart';
import '../../domain/entities/book_detail_entity.dart';

abstract class BookDetailsState extends Equatable {
  const BookDetailsState();

  @override
  List<Object> get props => [];
}

class BookDetailsInitial extends BookDetailsState {
  const BookDetailsInitial();
}

class BookDetailsLoading extends BookDetailsState {
  const BookDetailsLoading();
}

class BookDetailsLoaded extends BookDetailsState {
  final BookDetailEntity book;

  const BookDetailsLoaded(this.book);

  @override
  List<Object> get props => [book];
}

class BookDetailsError extends BookDetailsState {
  final String message;

  const BookDetailsError(this.message);

  @override
  List<Object> get props => [message];
}

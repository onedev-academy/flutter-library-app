import '../entities/book_detail_entity.dart';
import '../entities/book_list_entity.dart';
import '../../../../core/errors/failures.dart';
import 'package:dartz/dartz.dart';

abstract class BooksRepository {
  Future<Either<Failure, List<BookListEntity>>> getBooks();
  Future<Either<Failure, BookDetailEntity>> getBookDetails(int id);
}

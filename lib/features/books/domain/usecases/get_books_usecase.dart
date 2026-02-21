import '../entities/book_list_entity.dart';
import '../repositories/books_repository.dart';
import '../../../../core/errors/failures.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@Injectable()
class GetBooksUseCase {
  final BooksRepository repository;

  GetBooksUseCase(this.repository);

  Future<Either<Failure, List<BookListEntity>>> call() async {
    return await repository.getBooks();
  }
}

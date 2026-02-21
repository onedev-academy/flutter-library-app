import '../entities/book_detail_entity.dart';
import '../repositories/books_repository.dart';
import '../../../../core/errors/failures.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@Injectable()
class GetBookDetailsUseCase {
  final BooksRepository repository;

  GetBookDetailsUseCase(this.repository);

  Future<Either<Failure, BookDetailEntity>> call(int id) async {
    return await repository.getBookDetails(id);
  }
}

import '../../domain/entities/book_detail_entity.dart';
import '../../domain/entities/book_list_entity.dart';
import '../../domain/repositories/books_repository.dart';
import '../datasources/books_remote_data_source.dart';
import '../models/book_detail_model.dart';
import '../models/book_list_model.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: BooksRepository)
class BooksRepositoryImpl implements BooksRepository {
  final BooksRemoteDataSource remoteDataSource;

  BooksRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<BookListEntity>>> getBooks() async {
    try {
      final bookModels = await remoteDataSource.getBooks();
      final bookEntities = bookModels.map((model) => _mapBookListModelToEntity(model)).toList();
      return Right(bookEntities);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, BookDetailEntity>> getBookDetails(int id) async {
    try {
      final bookModel = await remoteDataSource.getBookDetails(id);
      final bookEntity = _mapBookDetailModelToEntity(bookModel);
      return Right(bookEntity);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  BookListEntity _mapBookListModelToEntity(BookListModel model) {
    return BookListEntity(
      id: model.id,
      title: model.title,
      author: model.author,
      type: model.type,
      description: model.description,
      price: model.price,
      rating: model.rating,
      image: model.image,
    );
  }

  BookDetailEntity _mapBookDetailModelToEntity(BookDetailModel model) {
    return BookDetailEntity(
      id: model.id,
      title: model.title,
      author: model.author,
      description: model.description,
      rating: model.rating,
      image: model.image,
    );
  }
}

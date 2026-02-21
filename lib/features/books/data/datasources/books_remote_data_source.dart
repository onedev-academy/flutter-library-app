import '../../../../core/network/http_client.dart';
import '../models/book_detail_model.dart';
import '../models/book_list_model.dart';
import 'package:injectable/injectable.dart';

abstract class BooksRemoteDataSource {
  Future<List<BookListModel>> getBooks();
  Future<BookDetailModel> getBookDetails(int id);
}

@Injectable(as: BooksRemoteDataSource)
class BooksRemoteDataSourceImpl implements BooksRemoteDataSource {
  final HttpClient httpClient;

  BooksRemoteDataSourceImpl({required this.httpClient});

  @override
  Future<List<BookListModel>> getBooks() async {
    final response = await httpClient.getList('https://onedev-academy.github.io/onedev-demo-api/books');
    return response.map((json) => BookListModel.fromJson(json as Map<String, dynamic>)).toList();
  }

  @override
  Future<BookDetailModel> getBookDetails(int id) async {
    final response = await httpClient.get('https://onedev-academy.github.io/onedev-demo-api/books/$id');
    return BookDetailModel.fromJson(response);
  }
}

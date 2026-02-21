// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:flutter_library_app/core/network/http_client.dart' as _i756;
import 'package:flutter_library_app/features/books/data/datasources/books_remote_data_source.dart'
    as _i700;
import 'package:flutter_library_app/features/books/data/repositories/books_repository_impl.dart'
    as _i816;
import 'package:flutter_library_app/features/books/domain/repositories/books_repository.dart'
    as _i1011;
import 'package:flutter_library_app/features/books/domain/usecases/get_book_details_usecase.dart'
    as _i89;
import 'package:flutter_library_app/features/books/domain/usecases/get_books_usecase.dart'
    as _i128;
import 'package:flutter_library_app/features/books/presentation/bloc/book_details_bloc.dart'
    as _i433;
import 'package:flutter_library_app/features/books/presentation/bloc/books_list_bloc.dart'
    as _i691;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i756.HttpClient>(() => _i756.HttpClient());
    gh.factory<_i700.BooksRemoteDataSource>(
      () => _i700.BooksRemoteDataSourceImpl(httpClient: gh<_i756.HttpClient>()),
    );
    gh.factory<_i1011.BooksRepository>(
      () => _i816.BooksRepositoryImpl(
        remoteDataSource: gh<_i700.BooksRemoteDataSource>(),
      ),
    );
    gh.factory<_i89.GetBookDetailsUseCase>(
      () => _i89.GetBookDetailsUseCase(gh<_i1011.BooksRepository>()),
    );
    gh.factory<_i128.GetBooksUseCase>(
      () => _i128.GetBooksUseCase(gh<_i1011.BooksRepository>()),
    );
    gh.factory<_i433.BookDetailsBloc>(
      () => _i433.BookDetailsBloc(
        getBookDetailsUseCase: gh<_i89.GetBookDetailsUseCase>(),
      ),
    );
    gh.factory<_i691.BooksListBloc>(
      () => _i691.BooksListBloc(getBooksUseCase: gh<_i128.GetBooksUseCase>()),
    );
    return this;
  }
}

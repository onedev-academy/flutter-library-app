import 'package:bloc/bloc.dart';
import '../../domain/usecases/get_books_usecase.dart';
import 'package:injectable/injectable.dart';
import 'books_list_event.dart';
import 'books_list_state.dart';

@Injectable()
class BooksListBloc extends Bloc<BooksListEvent, BooksListState> {
  final GetBooksUseCase getBooksUseCase;

  BooksListBloc({required this.getBooksUseCase}) : super(const BooksListInitial()) {
    on<GetBooksEvent>(_onGetBooks);
  }

  Future<void> _onGetBooks(GetBooksEvent event, Emitter<BooksListState> emit) async {
    emit(const BooksListLoading());
    
    final result = await getBooksUseCase();
    
    result.fold(
      (failure) => emit(BooksListError(failure.toString())),
      (books) => emit(BooksListLoaded(books)),
    );
  }
}

import 'package:bloc/bloc.dart';
import '../../domain/usecases/get_book_details_usecase.dart';
import 'package:injectable/injectable.dart';
import 'book_details_event.dart';
import 'book_details_state.dart';

@Injectable()
class BookDetailsBloc extends Bloc<BookDetailsEvent, BookDetailsState> {
  final GetBookDetailsUseCase getBookDetailsUseCase;

  BookDetailsBloc({required this.getBookDetailsUseCase}) : super(const BookDetailsInitial()) {
    on<GetBookDetailsEvent>(_onGetBookDetails);
  }

  Future<void> _onGetBookDetails(GetBookDetailsEvent event, Emitter<BookDetailsState> emit) async {
    emit(const BookDetailsLoading());
    
    final result = await getBookDetailsUseCase(event.bookId);
    
    result.fold(
      (failure) => emit(BookDetailsError(failure.toString())),
      (book) => emit(BookDetailsLoaded(book)),
    );
  }
}

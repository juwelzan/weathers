// ignore_for_file: avoid_print

import 'package:bloc/bloc.dart';
part 'search_event.dart';
part 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  SearchBloc() : super(SearchState()) {
    on<SearchBoxOpen>(_searchPopupOpen);
    on<SearchBoxClose>(_searchPopupClose);
  }
  void _searchPopupOpen(SearchBoxOpen event, Emitter<SearchState> emit) {
    emit(state.copyWith(isPopUp: true));
    print(state.isPopUp);
  }

  void _searchPopupClose(SearchBoxClose event, Emitter<SearchState> emit) {
    emit(state.copyWith(isPopUp: false));
  }
}

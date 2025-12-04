part of 'search_bloc.dart';

class SearchState {
  bool isPopUp;
  SearchState({this.isPopUp = false});
  SearchState copyWith({bool? isPopUp}) {
    return SearchState(isPopUp: isPopUp ?? this.isPopUp);
  }
}

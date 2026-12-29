import 'package:bloc/bloc.dart';

class PageViewModel extends Cubit<int> {
  PageViewModel() : super(0);

  void setPage(int page) {
    emit(page);
  }
}

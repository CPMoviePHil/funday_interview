import 'package:bloc/bloc.dart';

abstract class ValueNotifierCubit<T> extends Cubit<T> {
  ValueNotifierCubit(super.initialState);

  void change(T value) {
    if (value != state) {
      emit(value);
    }
  }
}
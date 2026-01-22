import 'package:flutter_bloc/flutter_bloc.dart';

// Cubit quản lý state là số nguyên
class CounterCubit extends Cubit<int> {
  CounterCubit() : super(0); // state ban đầu

  void increment() => emit(state + 1);
  void decrement() => emit(state - 1);
}

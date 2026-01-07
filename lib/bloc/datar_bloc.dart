import 'package:bloc_exercise/bloc/datar_event.dart';
import 'package:bloc_exercise/bloc/datar_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DatarBloc extends Bloc<DatarEvent, DatarState> {
  DatarBloc() : super(DatarState(hasil: 0)) {
    // on<HitungKelilingPersegiPanjang>((event, emit) {
    //   final keliling = 2 * (event.panjang + event.lebar);
    //   emit(DatarState(hasil: keliling));
    // });

    // on<HitungLuasPersegiPanjang>((event, emit) {
    //   final luas = event.panjang * event.lebar;
    //   emit(DatarState(hasil: luas));
    // });

    on<ResetHasil>((event, emit) {
      emit(DatarState(hasil: 0));
    });

    on<HitungPersegiPanjang>((event, emit) {
      final double hitung;
      if (event.operation == Operasi.keliling) {
        hitung = 2 * (event.panjang + event.lebar);
      } else {
        hitung = event.panjang * event.lebar;
      }
      emit(DatarState(hasil: hitung));
    });
  }
}

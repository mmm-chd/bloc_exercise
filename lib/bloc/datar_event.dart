abstract class DatarEvent {}

// class HitungKelilingPersegiPanjang extends DatarEvent {
//   final double panjang;
//   final double lebar;

//   HitungKelilingPersegiPanjang({required this.panjang, required this.lebar});
// }

// class HitungLuasPersegiPanjang extends DatarEvent {
//   final double panjang;
//   final double lebar;

//   HitungLuasPersegiPanjang({required this.panjang, required this.lebar});
// }

enum Operasi { luas, keliling }

class HitungPersegiPanjang extends DatarEvent {
  final double panjang;
  final double lebar;
  final Operasi operation;

  HitungPersegiPanjang({
    required this.panjang,
    required this.lebar,
    required this.operation,
  });
}

class ResetHasil extends DatarEvent {}

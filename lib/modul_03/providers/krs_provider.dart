import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/krs_course.dart';

class KrsNotifier extends Notifier<List<KrsCourse>> {
  @override
  List<KrsCourse> build() {
    return KrsCourse.generateKrsCourses();
  }

  bool tambahMataKuliah(KrsCourse course) {
    // Cek apakah mata kuliah sudah ada
    final exists = state.any(
      (c) => c.code.toUpperCase() == course.code.toUpperCase(),
    );

    // Jika sudah ada, jangan tambahkan
    if (exists) {
      return false;
    }

    // Cek batas maksimal SKS
    if (totalSKS + course.sks > 24) {
      return false;
    }

    // Tambahkan mata kuliah
    state = [...state, course];

    return true;
  }

  void hapusMataKuliah(String code) {
    state = state
        .where(
          (c) => c.code.toUpperCase() != code.toUpperCase(),
        )
        .toList();
  }

  int get totalSKS {
    return state.fold(
      0,
      (sum, course) => sum + course.sks,
    );
  }
}

final krsProvider =
    NotifierProvider<KrsNotifier, List<KrsCourse>>(
  KrsNotifier.new,
);

final totalSKSProvider = Provider<int>((ref) {
  final krsCourses = ref.watch(krsProvider);

  return krsCourses.fold(
    0,
    (sum, course) => sum + course.sks,
  );
});

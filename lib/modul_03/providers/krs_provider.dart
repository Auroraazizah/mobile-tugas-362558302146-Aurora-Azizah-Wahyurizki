import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/krs_course.dart';

class KrsNotifier extends Notifier<List<KrsCourse>> {

@override
  List<KrsCourse> build() => KrsCourse.generateKrsCourses();

  bool tambahMataKuliah(KrsCourse Course) {
    final exists = state.any((c) => c.code.toUpperCase() == Course.code.toUpperCase());
    if (!exists) return false;
    
    if(totalSKS + Course.sks > 24) return false;

    state = [...state, Course];
    return true;
  }

  void hapusMataKuliah(String code) {
    state = state.where((c) => c.code != code).toList();
  }

  int get totalSKS => state.fold(0, (sum, c) => sum + c.sks);
}

final krsProvider = NotifierProvider<KrsNotifier, List<KrsCourse>>(
  KrsNotifier.new,
);

final totalSKSProvider = Provider<int>((ref) {
  final krsCourses = ref.watch(krsProvider);
  return krsCourses.fold(0, (sum, c) => sum + c.sks);
});
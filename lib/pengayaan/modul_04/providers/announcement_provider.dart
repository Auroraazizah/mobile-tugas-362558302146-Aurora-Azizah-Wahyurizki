import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../modul_04/models/announcement.dart';
import '../../../modul_04/repositories/announcement_repository.dart';
import '../../../modul_04/repositories/announcement_repository_impl.dart';
import '../../../modul_04/repositories/sample_announcement_repository.dart';


// ======================================================
// MODE DATA: SAMPLE / REAL
// ======================================================

class UseSampleDataNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void setMode(bool value) {
    state = value;
  }
}

final useSampleDataProvider =
    NotifierProvider<UseSampleDataNotifier, bool>(
  UseSampleDataNotifier.new,
);


// ======================================================
// REPOSITORY PROVIDER
// ======================================================

final announcementRepositoryProvider =
    Provider<AnnouncementRepository>((ref) {
  final useSample = ref.watch(useSampleDataProvider);

  if (useSample) {
    return SampleAnnouncementRepository();
  }

  return AnnouncementRepositoryImpl();
});


// ======================================================
// KATEGORI TERPILIH
// ======================================================

class SelectedCategoryNotifier extends Notifier<String> {
  @override
  String build() => 'Semua';

  void select(String category) {
    state = category;
  }
}

final selectedCategoryProvider =
    NotifierProvider<SelectedCategoryNotifier, String>(
  SelectedCategoryNotifier.new,
);


// ======================================================
// PENGUMUMAN
// ======================================================

final announcementsProvider =
    FutureProvider<List<Announcement>>((ref) async {
  final repository = ref.watch(announcementRepositoryProvider);
  final category = ref.watch(selectedCategoryProvider);

  return repository.getAnnouncements(
    category: category,
  );
});
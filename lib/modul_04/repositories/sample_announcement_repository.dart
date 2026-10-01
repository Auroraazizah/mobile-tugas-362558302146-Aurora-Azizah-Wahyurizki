import '../models/announcement.dart';
import 'announcement_repository.dart';

class SampleAnnouncementRepository implements AnnouncementRepository {
  final List<Announcement> _data =
      List<Announcement>.from(Announcement.getSampleAnnouncements());

  @override
  Future<List<Announcement>> getAnnouncements({String? category}) async {
    // Beri sedikit delay untuk mensimulasikan proses loading
    await Future<void>.delayed(const Duration(milliseconds: 800));

    if (category == null || category == 'Semua' || category.isEmpty) {
      return List<Announcement>.unmodifiable(_data);
    }

    return _data
        .where((item) =>
            item.category.toLowerCase() == category.toLowerCase())
        .toList();
  }

  @override
  Future<Announcement> addAnnouncement(Announcement announcement) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    _data.add(announcement);
    return announcement;
  }
}
import '../models/announcement.dart';
import '../services/announcement_api.dart';
import 'announcement_repository.dart';

class AnnouncementRepositoryImpl implements AnnouncementRepository {
  final AnnouncementApi _api;

  AnnouncementRepositoryImpl({AnnouncementApi? api})
      : _api = api ?? AnnouncementApi();

  @override
  Future<List<Announcement>> getAnnouncements({String? category}) async {
    final list = await _api.ambilPengumuman();
    if (category == null || category == 'Semua' || category.isEmpty) {
      return list;
    }
    return list
        .where((item) =>
            item.category.toLowerCase() == category.toLowerCase())
        .toList();
  }

  @override
  Future<Announcement> addAnnouncement(Announcement announcement) async {
    // Simulasi respons penambahan data dari REST API
    return announcement;
  }
}
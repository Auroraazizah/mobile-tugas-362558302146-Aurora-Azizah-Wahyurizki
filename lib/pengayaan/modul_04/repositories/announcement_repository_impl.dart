import 'package:dio/dio.dart';
import '../../../modul_04/models/announcement.dart';
import '../datasources/announcement_remote_datasource.dart';
import '../../../modul_04/repositories/announcement_repository.dart';

class AnnouncementRepositoryImpl implements AnnouncementRepository {
  final AnnouncementRemoteDataSource _dataSource;

  AnnouncementRepositoryImpl({AnnouncementRemoteDataSource? dataSource})
      : _dataSource = dataSource ?? AnnouncementRemoteDataSource();

  static const List<String> _daftarKategori = [
    'Akademik',
    'Beasiswa',
    'Kegiatan',
    'Prestasi',
  ];

  @override
  Future<List<Announcement>> getAnnouncements({String? category}) async {
    try {
      final rawList = await _dataSource.fetchAnnouncementsRaw();
      
      final list = List<Announcement>.generate(
        rawList.length,
        (i) {
          final mentah = rawList[i] as Map<String, dynamic>;
          return Announcement.fromJson({
            'id': mentah['id'],
            'title': mentah['title'],
            'content': mentah['body'],
            'author': 'Bagian Akademik Poliwangi',
            'category': _daftarKategori[i % _daftarKategori.length],
            'date': '2026-09-${(i % 28 + 1).toString().padLeft(2, '0')}',
            'readCount': (i + 1) * 37,
          });
        },
        growable: false,
      );

      if (category == null || category == 'Semua' || category.isEmpty) {
        return list;
      }

      return list
          .where((item) => item.category.toLowerCase() == category.toLowerCase())
          .toList();
    } on DioException catch (e) {
      String errorMessage;
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          errorMessage = 'Koneksi ke server timeout. Periksa sambungan internet Anda.';
          break;
        case DioExceptionType.connectionError:
          errorMessage = 'Gagal terhubung ke server. Periksa koneksi data atau Wi-Fi Anda.';
          break;
        case DioExceptionType.badResponse:
          errorMessage = 'Server merespons dengan kesalahan (${e.response?.statusCode}).';
          break;
        default:
          errorMessage = 'Terjadi kendala jaringan: ${e.message ?? 'Kesalahan tidak diketahui'}';
      }
      throw Exception(errorMessage);
    }
  }

  @override
  Future<Announcement> addAnnouncement(Announcement announcement) async {
    return announcement;
  }
}
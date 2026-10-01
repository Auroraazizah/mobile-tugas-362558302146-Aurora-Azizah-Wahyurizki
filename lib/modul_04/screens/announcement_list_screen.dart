import 'package:flutter/material.dart';
import 'package:poliwangi_academic_dashboard/modul_04/models/announcement.dart';
import 'package:poliwangi_academic_dashboard/modul_04/services/announcement_api.dart';
import 'package:poliwangi_academic_dashboard/modul_04/screens/announcement_detail_screen.dart';

class AnnouncementListScreen extends StatefulWidget {
  const AnnouncementListScreen({super.key, this.api});

  final AnnouncementApi? api;

  @override
  State<AnnouncementListScreen> createState() =>
      _AnnouncementListScreenState();
}

class _AnnouncementListScreenState extends State<AnnouncementListScreen> {
  static const List<String> _kategori = <String>[
    'Semua',
    'Akademik',
    'Beasiswa',
    'Kegiatan',
    'Prestasi',
  ];

  late final AnnouncementApi _api = widget.api ?? AnnouncementApi();

  late Future<List<Announcement>> _futurePengumuman;

  String _kategoriTerpilih = 'Semua';

  @override
  void initState() {
    super.initState();
    _futurePengumuman = _api.ambilPengumuman();
  }

  @override
  void dispose() {
    _api.tutup();
    super.dispose();
  }

  Future<void> _muatUlang() async {
    final Future<List<Announcement>> futureBaru =
        _api.ambilPengumuman();

    setState(() {
      _futurePengumuman = futureBaru;
    });

    try {
      await futureBaru;
    } catch (_) {}
  }

  void _pilihKategori(String kategori) {
    if (kategori == _kategoriTerpilih) return;

    setState(() {
      _kategoriTerpilih = kategori;
    });
  }

  void _bukaDetail(Announcement announcement) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => AnnouncementDetailScreen(
          announcement: announcement,
        ),
      ),
    );
  }

  Widget _buildBarisFilter() {
    return SizedBox(
      height: 60,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 10,
        ),
        scrollDirection: Axis.horizontal,
        itemCount: _kategori.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final String kategori = _kategori[index];
          final bool terpilih = kategori == _kategoriTerpilih;

          return ChoiceChip(
            label: Text(kategori),
            selected: terpilih,
            onSelected: (_) => _pilihKategori(kategori),
          );
        },
      ),
    );
  }

  Widget _buildMemuat() {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildGagal(Object? error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.red,
            ),
            const SizedBox(height: 16),
            const Text(
              'Gagal memuat pengumuman',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              '$error',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _muatUlang,
              icon: const Icon(Icons.refresh),
              label: const Text('Coba Lagi'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildKosong() {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Icon(
              Icons.notifications_none,
              size: 64,
              color: Colors.grey,
            ),
            SizedBox(height: 16),
            Text(
              'Tidak ada pengumuman',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Belum ada pengumuman untuk kategori ini.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDaftar(List<Announcement> daftar) {
    return RefreshIndicator(
      onRefresh: _muatUlang,
      child: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: daftar.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final Announcement announcement = daftar[index];

          return Card(
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => _bukaDetail(announcement),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: Text(
                            announcement.title,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const Icon(
                          Icons.chevron_right,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Chip(
                      label: Text(announcement.category),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      announcement.content,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Portal Pengumuman TRPL'),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Segarkan Data',
            onPressed: _muatUlang,
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          _buildBarisFilter(),
          const Divider(height: 1),
          Expanded(
            child: FutureBuilder<List<Announcement>>(
              future: _futurePengumuman,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return _buildMemuat();
                }

                if (snapshot.hasError) {
                  return _buildGagal(snapshot.error);
                }

                final List<Announcement> semua =
                    snapshot.data ?? const <Announcement>[];

                final List<Announcement> tampil =
                    _kategoriTerpilih == 'Semua'
                        ? semua
                        : semua
                            .where(
                              (Announcement item) =>
                                  item.category.toLowerCase() ==
                                  _kategoriTerpilih.toLowerCase(),
                            )
                            .toList(growable: false);

                if (tampil.isEmpty) {
                  return _buildKosong();
                }

                return _buildDaftar(tampil);
              },
            ),
          ),
        ],
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import '../models/announcement.dart';
// import '../repositories/announcement_repository.dart';
// import '../repositories/announcement_repository_impl.dart';
// import '../widgets/announcement_card.dart';
// import 'announcement_detail_screen.dart';

// class AnnouncementListScreen extends StatefulWidget {
//   final AnnouncementRepository? repository;

//   const AnnouncementListScreen({super.key, this.repository});

//   @override
//   State<AnnouncementListScreen> createState() => _AnnouncementListScreenState();
// }

// class _AnnouncementListScreenState extends State<AnnouncementListScreen> {
//   static const List<String> _kategori = <String>[
//     'Semua',
//     'Akademik',
//     'Beasiswa',
//     'Kegiatan',
//     'Prestasi',
//   ];

//   // Gunakan AnnouncementRepository sebagai penyedia data
//   late final AnnouncementRepository _repository =
//       widget.repository ?? AnnouncementRepositoryImpl();

//   late Future<List<Announcement>> _futurePengumuman;
//   String _kategoriTerpilih = 'Semua';

//   @override
//   void initState() {
//     super.initState();
//     _futurePengumuman = _repository.getAnnouncements(category: _kategoriTerpilih);
//   }

//   Future<void> _muatUlang() async {
//     final futureBaru = _repository.getAnnouncements(category: _kategoriTerpilih);
//     setState(() {
//       _futurePengumuman = futureBaru;
//     });
//     try {
//       await futureBaru;
//     } catch (_) {}
//   }

//   void _pilihKategori(String kategori) {
//     if (kategori == _kategoriTerpilih) return;
//     setState(() {
//       _kategoriTerpilih = kategori;
//       // Memanggil repository dengan parameter kategori
//       _futurePengumuman = _repository.getAnnouncements(category: _kategoriTerpilih);
//     });
//   }

//   void _bukaDetail(Announcement announcement) {
//     Navigator.push(
//       context,
//       MaterialPageRoute<void>(
//         builder: (_) => AnnouncementDetailScreen(announcement: announcement),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Portal Pengumuman TRPL'),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.refresh),
//             tooltip: 'Segarkan Data',
//             onPressed: _muatUlang,
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           // Baris Filter Kategori
//           SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//             child: Row(
//               children: _kategori.map((kategori) {
//                 return Padding(
//                   padding: const EdgeInsets.only(right: 8),
//                   child: ChoiceChip(
//                     label: Text(kategori),
//                     selected: _kategoriTerpilih == kategori,
//                     onSelected: (selected) {
//                       if (selected) {
//                         _pilihKategori(kategori);
//                       }
//                     },
//                   ),
//                 );
//               }).toList(),
//             ),
//           ),
//           const Divider(height: 1),

//           Expanded(
//             child: RefreshIndicator(
//               onRefresh: _muatUlang,
//               child: FutureBuilder<List<Announcement>>(
//                 future: _futurePengumuman,
//                 builder: (context, snapshot) {
//                   // 1. KEADAAN MEMUAT (LOADING)
//                   if (snapshot.connectionState != ConnectionState.done) {
//                     return const Center(
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           CircularProgressIndicator(),
//                           SizedBox(height: 12),
//                           Text('Memuat pengumuman...'),
//                         ],
//                       ),
//                     );
//                   }

//                   // 2. KEADAAN GAGAL (ERROR)
//                   if (snapshot.hasError) {
//                     return Center(
//                       child: Padding(
//                         padding: const EdgeInsets.all(24.0),
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             const Icon(Icons.cloud_off_rounded, size: 64, color: Colors.red),
//                             const SizedBox(height: 16),
//                             Text(
//                               '${snapshot.error}',
//                               textAlign: TextAlign.center,
//                               style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
//                             ),
//                             const SizedBox(height: 16),
//                             FilledButton.icon(
//                               onPressed: _muatUlang,
//                               icon: const Icon(Icons.refresh),
//                               label: const Text('Coba Lagi'),
//                             ),
//                           ],
//                         ),
//                       ),
//                     );
//                   }

//                   final dataTampil = snapshot.data ?? const <Announcement>[];

//                   // 3. KEADAAN KOSONG (EMPTY)
//                   if (dataTampil.isEmpty) {
//                     return Center(
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           const Icon(Icons.inbox_outlined, size: 64, color: Colors.grey),
//                           const SizedBox(height: 12),
//                           Text('Belum ada pengumuman untuk kategori "$_kategoriTerpilih".'),
//                         ],
//                       ),
//                     );
//                   }

//                   // 4. KEADAAN BERHASIL (SUCCESS)
//                   return ListView.builder(
//                     padding: const EdgeInsets.all(16),
//                     itemCount: dataTampil.length,
//                     itemBuilder: (context, index) {
//                       final item = dataTampil[index];
//                       return AnnouncementCard(
//                         announcement: item,
//                         onTap: () => _bukaDetail(item),
//                       );
//                     },
//                   );
//                 },
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
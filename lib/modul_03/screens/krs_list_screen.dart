import 'package:flutter/material.dart';
import '../models/krs_course.dart';
import '../widgets/krs_course_tile.dart';
import 'add_krs_screen.dart';
import 'course_detail_screen.dart';

const int batasSksSemester = 24;
const int ambangPeringatanSks = 21;

class KrsListScreen extends StatefulWidget {
  const KrsListScreen({super.key});

  @override
  State<KrsListScreen> createState() => _KrsListScreenState();
}

class _KrsListScreenState extends State<KrsListScreen> {
  final List<KrsCourse> _courses =
      List<KrsCourse>.from(KrsCourse.generateKrsCourses());

  int get _totalSks {
    return _courses.fold(
      0,
      (total, course) => total + course.sks,
    );
  }

  void _tampilkanPesan(String pesan) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(pesan)),
    );
  }

  void _bukaDetail(KrsCourse course) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CourseDetailScreen(
          courseCode: course.code,
          course: course,
        ),
      ),
    );
  }

  Future<void> _bukaFormTambah() async {
    final KrsCourse? courseBaru = await Navigator.push<KrsCourse>(
      context,
      MaterialPageRoute(
        builder: (_) => const AddKrsScreen(),
      ),
    );

    if (!mounted || courseBaru == null) return;

    final bool duplikat = _courses.any(
      (course) =>
          course.code.toUpperCase() == courseBaru.code.toUpperCase(),
    );

    if (duplikat) {
      _tampilkanPesan(
        'Kode ${courseBaru.code} sudah ada di rencana studi.',
      );
      return;
    }

    final int totalBaru = _totalSks + courseBaru.sks;

    if (totalBaru > batasSksSemester) {
      _tampilkanPesan(
        'Total SKS akan menjadi $totalBaru, '
        'melebihi batas $batasSksSemester SKS.',
      );
      return;
    }

    setState(() {
      _courses.add(courseBaru);
    });

    _tampilkanPesan(
      '${courseBaru.name} ditambahkan ke rencana studi.',
    );
  }

  Future<void> _konfirmasiHapus(KrsCourse course) async {
    final bool? dikonfirmasi = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Hapus mata kuliah?'),
          content: Text(
            'Yakin ingin membatalkan pengambilan '
            '"${course.name}" (${course.sks} SKS)?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );

    if (!mounted || dikonfirmasi != true) return;

    setState(() {
      _courses.removeWhere(
        (item) => item.code == course.code,
      );
    });

    _tampilkanPesan(
      '${course.name} dihapus dari rencana studi.',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rencana Studi (KRS)'),
        backgroundColor: const Color(0xFF0284C7),
        foregroundColor: Colors.white,
      ),

      body: Column(
        children: [
          // =========================
          // TOTAL SKS
          // =========================
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: Colors.blue.shade50,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total Akumulasi SKS:',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Chip(
                  label: Text(
                    '$_totalSks / $batasSksSemester SKS',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  backgroundColor:
                      _totalSks >= ambangPeringatanSks
                          ? Colors.orange.shade100
                          : Colors.blue.shade100,
                ),
              ],
            ),
          ),

          // =========================
          // DAFTAR MATA KULIAH
          // =========================
          Expanded(
            child: _courses.isEmpty
                ? const Center(
                    child: Text(
                      'Belum ada mata kuliah yang diambil.',
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _courses.length,
                    itemBuilder: (context, index) {
                      final KrsCourse course = _courses[index];

                      return Padding(
                        padding: const EdgeInsets.only(
                          bottom: 12,
                        ),
                        child: KrsCourseTile(
                          course: course,
                          onTap: () => _bukaDetail(course),
                          onDelete: () =>
                              _konfirmasiHapus(course),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),

      // =========================
      // TAMBAH MATA KULIAH
      // =========================
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _bukaFormTambah,
        icon: const Icon(Icons.add),
        label: const Text('Tambah Matkul'),
      ),
    );
  }
}

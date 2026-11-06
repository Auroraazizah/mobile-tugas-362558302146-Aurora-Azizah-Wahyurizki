import 'package:flutter/material.dart';
import 'models/course.dart';
import 'widgets/course_card.dart';
import 'widgets/header_banner.dart';

class AcademicDashboardScreen extends StatefulWidget {
  const AcademicDashboardScreen({super.key});

  @override
  State<AcademicDashboardScreen> createState() => _AcademicDashboardScreenState();
}

class _AcademicDashboardScreenState extends State<AcademicDashboardScreen> {
  String _selectedCategory = 'Semua';

  @override
  Widget build(BuildContext context) {
    final allCourses = Course.generateCourses();

    // TANTANGAN 3: Hitung Akumulasi Total SKS
    final totalSks = allCourses.fold<int>(0, (sum, course) => sum + course.sks);

    // TANTANGAN 1: Filter Daftar Mata Kuliah
    final filteredCourses = allCourses.where((course) {
      if (_selectedCategory.toLowerCase() == 'semua') return true;
      return course.category.toLowerCase() == _selectedCategory.toLowerCase();
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Akademik TRPL', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF0284C7),
        foregroundColor: Colors.white,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 600;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const HeaderBanner(),
              const SizedBox(height: 16),

              // TANTANGAN 3: Indikator SKS & Kotak Peringatan Kuota
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: totalSks > 24 ? Colors.red.shade50 : Colors.lightBlue.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: totalSks > 24 ? Colors.red : Colors.lightBlue.shade300,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Akumulasi SKS Semester Ini',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Chip(
                          label: Text(
                            '$totalSks / 24 SKS',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: totalSks > 24 ? Colors.red : Colors.lightBlue.shade900,
                            ),
                          ),
                          backgroundColor: totalSks > 24 ? Colors.red.shade100 : Colors.lightBlue.shade100,
                        ),
                      ],
                    ),
                    if (totalSks > 24) ...[
                      const SizedBox(height: 8),
                      const Row(
                        children: [
                          Icon(Icons.warning_amber_rounded, color: Colors.red),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Peringatan: Total SKS melebihi batas maksimal 24 SKS!',
                              style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // TANTANGAN 1: Filter Kategori (Wrap & ChoiceChip)
              Wrap(
                spacing: 8.0,
                children: ['Semua', 'Teori', 'Praktikum'].map((category) {
                  return ChoiceChip(
                    label: Text(category),
                    selected: _selectedCategory == category,
                    onSelected: (selected) {
                      if (selected) {
                        setState(() {
                          _selectedCategory = category;
                        });
                      }
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),

              Text(
                'Mata Kuliah Semester 5 (${filteredCourses.length} Terdaftar)',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              // TANTANGAN 4: Layout Responsif (Grid 2 Kolom untuk Layar Wide >= 600dp, ListView 1 Kolom untuk HP)
              if (isWide)
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 2.2,
                  ),
                  itemCount: filteredCourses.length,
                  itemBuilder: (context, index) {
                    return CourseCard(course: filteredCourses[index]);
                  },
                )
              else
                ...filteredCourses.map((course) => CourseCard(course: course)),
            ],
          );
        },
      ),
    );
  }
}
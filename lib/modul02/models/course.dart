class Course{
    final String code;
    final String name;
    final String lecturer;
    final int sks;
    final double progress;
    final String room;
    final String category;

    const Course({
        required this.code,
        required this.name,
        required this.lecturer,
        required this.sks,
        required this.progress,
        required this.category,
        this.room = "Lab Komputer 3",
    });

    static List<Course> generateCourses() {
        return const [
            Course(
                code: "TRPL501",
                name: "Pemrograman Perangkat Bergerak",
                lecturer: "Sepyan Purnama Kristanto",
                sks: 4,
                progress: 0.25,
                room: "Lab Komputer 3",
                category: "Praktikum",
            ),
            Course(
                code: "TRPL502",
                name: "Arsitektur Perangkat Lunak",
                lecturer: "Tim Dosen TRPL",
                sks: 3,
                progress: 0.40,
                room: "Ruang Teori 201",
                category: "Teori",
            ),
            Course(
                code: "TRPL503",
                name: "Manajemen Proyek Agile & DevOps",
                lecturer: "Tim Dosen TRPL",
                sks: 3,
                progress: 0.60,
                room: "Ruang Teori 140",
                category: "Teori",
            ),
            Course(
                code: "TRPL504",
                name: "Peminjaman Mutu Perangkat Lunak",
                lecturer: "Tim Dosen TRPL",
                sks: 2,
                progress: 0.15,
                room: "Lab Jaringan",
                category: "Praktikum",
            ),
        ];
    }
}
class Workshop {
  final String id;
  final String judul;
  final String tanggal;
  final String lokasi;
  final int kuotaTotal;
  final int kuotaTerisi;
  final String kategori;
  final String deskripsi;

  Workshop({
    required this.id,
    required this.judul,
    required this.tanggal,
    required this.lokasi,
    required this.kuotaTotal,
    required this.kuotaTerisi,
    required this.kategori,
    required this.deskripsi,
  });

  int get sisaKuota => kuotaTotal - kuotaTerisi;

  bool get masihAda => sisaKuota > 0;

  double get persentaseTerisi => kuotaTerisi / kuotaTotal;
}

final List<Workshop> daftarWorkshop = [
  Workshop(
    id: '1',
    judul: 'Flutter Lanjutan 2026',
    tanggal: 'Sabtu, 12 Mei 2026 · 09.00 WIB',
    lokasi: 'Gedung B, Lantai 3',
    kuotaTotal: 40,
    kuotaTerisi: 28,
    kategori: 'Mobile Dev',
    deskripsi:
        'Pelajari state management, animasi, dan integrasi API di Flutter secara mendalam bersama praktisi industri.',
  ),
  Workshop(
    id: '2',
    judul: 'UI/UX Design Thinking',
    tanggal: 'Minggu, 18 Mei 2026 · 10.00 WIB',
    lokasi: 'Lab Komputer 2',
    kuotaTotal: 30,
    kuotaTerisi: 25,
    kategori: 'Design',
    deskripsi:
        'Workshop intensif merancang pengalaman pengguna yang bermakna menggunakan metode design thinking dan prototyping di Figma.',
  ),
  Workshop(
    id: '3',
    judul: 'Machine Learning Dasar',
    tanggal: 'Sabtu, 24 Mei 2026 · 08.00 WIB',
    lokasi: 'Aula Fakultas, Lt. 1',
    kuotaTotal: 50,
    kuotaTerisi: 50,
    kategori: 'AI / ML',
    deskripsi:
        'Pengenalan konsep machine learning, supervised learning, dan implementasi model sederhana menggunakan Python dan scikit-learn.',
  ),
  Workshop(
    id: '4',
    judul: 'Backend dengan Node.js',
    tanggal: 'Jumat, 30 Mei 2026 · 13.00 WIB',
    lokasi: 'Lab Jaringan, Gedung C',
    kuotaTotal: 35,
    kuotaTerisi: 10,
    kategori: 'Backend',
    deskripsi:
        'Bangun REST API yang scalable menggunakan Node.js, Express, dan PostgreSQL. Cocok untuk pemula hingga menengah.',
  ),
  Workshop(
    id: '5',
    judul: 'Cybersecurity Essentials',
    tanggal: 'Sabtu, 7 Juni 2026 · 09.00 WIB',
    lokasi: 'Ruang Seminar, Gedung A',
    kuotaTotal: 45,
    kuotaTerisi: 30,
    kategori: 'Security',
    deskripsi:
        'Pahami ancaman siber terkini, ethical hacking dasar, dan cara melindungi sistem dari serangan umum.',
  ),
];

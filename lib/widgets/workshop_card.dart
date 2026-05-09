import 'package:flutter/material.dart';
import '../models/workshop_model.dart';

class WorkshopCard extends StatelessWidget {
  final Workshop workshop;
  final VoidCallback onDaftar;

  const WorkshopCard({
    super.key,
    required this.workshop,
    required this.onDaftar,
  });

  Color _kategoriColor(BuildContext context) {
    final Map<String, Color> warna = {
      'Mobile Dev': const Color(0xFF1565C0),
      'Design': const Color(0xFF6A1B9A),
      'AI / ML': const Color(0xFF00695C),
      'Backend': const Color(0xFF558B2F),
      'Security': const Color(0xFFBF360C),
    };
    return warna[workshop.kategori] ?? Theme.of(context).colorScheme.primary;
  }

  Color _kuotaColor() {
    if (!workshop.masihAda) return Colors.red.shade700;
    if (workshop.persentaseTerisi >= 0.8) return Colors.orange.shade700;
    return Colors.green.shade700;
  }

  @override
  Widget build(BuildContext context) {
    final kategoriColor = _kategoriColor(context);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.shade200, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header strip dengan kategori badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: kategoriColor.withOpacity(0.08),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    workshop.judul,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.grey.shade900,
                      height: 1.3,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: kategoriColor.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: kategoriColor.withOpacity(0.3),
                      width: 0.5,
                    ),
                  ),
                  child: Text(
                    workshop.kategori,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: kategoriColor,
                    ),
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Tanggal
                _InfoRow(
                  icon: Icons.calendar_today_outlined,
                  text: workshop.tanggal,
                ),
                const SizedBox(height: 6),

                // Lokasi
                _InfoRow(
                  icon: Icons.location_on_outlined,
                  text: workshop.lokasi,
                ),
                const SizedBox(height: 6),

                // Kuota dengan progress bar
                Row(
                  children: [
                    Icon(
                      Icons.people_outline,
                      size: 15,
                      color: Colors.grey.shade500,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'Kuota: ',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    Text(
                      workshop.masihAda
                          ? 'Sisa ${workshop.sisaKuota} / ${workshop.kuotaTotal} tempat'
                          : 'Penuh (${workshop.kuotaTotal}/${workshop.kuotaTotal})',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: _kuotaColor(),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                // Progress bar kuota
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: workshop.persentaseTerisi,
                    backgroundColor: Colors.grey.shade200,
                    valueColor: AlwaysStoppedAnimation<Color>(_kuotaColor()),
                    minHeight: 5,
                  ),
                ),
              ],
            ),
          ),

          // Tombol Daftar
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (!workshop.masihAda)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      'Kuota Penuh',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade500,
                      ),
                    ),
                  )
                else
                  ElevatedButton(
                    onPressed: onDaftar,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kategoriColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      'Daftar Sekarang',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 15, color: Colors.grey.shade500),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey.shade700,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }
}

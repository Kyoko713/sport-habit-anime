import 'package:flutter/material.dart';
import '../models/habit.dart';

class HabitDetailPage extends StatelessWidget {
  final Habit habit;
  final VoidCallback onToggleToday;

  const HabitDetailPage({
    super.key,
    required this.habit,
    required this.onToggleToday,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDone = habit.isDoneToday;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          habit.name,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // GAMBAR BESAR
              ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Image.asset(habit.imagePath, fit: BoxFit.cover),
                ),
              ),
              const SizedBox(height: 20),

              // TITLE + CHIP KATEGORI
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      habit.name,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: cs.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      "SPORT",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: cs.primary,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              // STATUS HARI INI
              Row(
                children: [
                  Icon(
                    isDone ? Icons.check_circle_rounded : Icons.circle_outlined,
                    size: 28,
                    color: isDone ? Colors.green : Colors.redAccent,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      isDone
                          ? "Misi hari ini berhasil! Kamu makin dekat jadi Pro Player! ⚡"
                          : "Latihan belum dikerjakan! Rivalmu sudah selangkah lebih maju! 🔥",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: isDone ? Colors.green : Colors.redAccent,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // DESKRIPSI ANIME
              const Text(
                "Penjelasan Latihan ala Anime",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 10),

              const Text(
                "Latihan ini adalah bagian dari perjalananmu menjadi atlet terbaik! "
                "Setiap repetisi membawa kamu makin dekat dengan level protagonis anime olahraga. "
                "Ingat—kemenangan bukan soal bakat, tapi konsistensi, tekad, dan spirit tanpa menyerah! 💪🔥",
                style: TextStyle(height: 1.45, fontSize: 15),
              ),

              const SizedBox(height: 30),

              // TOMBOL TOGGLE DONE
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    habit.isDoneToday = !habit.isDoneToday;
                    onToggleToday();
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: isDone ? Colors.grey.shade300 : cs.primary,
                    foregroundColor: isDone ? Colors.black87 : Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  icon: Icon(
                    isDone ? Icons.restart_alt_rounded : Icons.check_rounded,
                    size: 24,
                  ),
                  label: Text(
                    isDone
                        ? "Batalkan — Pertarungan Belum Selesai!"
                        : "Selesaikan Misi Hari Ini! ⚡",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // BACK BUTTON
              Center(
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    "Kembali ke daftar latihan",
                    style: TextStyle(fontSize: 14),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

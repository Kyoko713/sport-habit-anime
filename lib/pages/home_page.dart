import 'package:flutter/material.dart';
import '../models/habit.dart';
import '../widgets/habit_tile.dart';
import 'habit_detail_page.dart'; // <--- IMPORT DETAIL PAGE

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // LIST OLAHRAGA + GAMBAR
  final List<Habit> _habits = [
    Habit(name: 'Latihan Volley', imagePath: 'assets/images/volley.png'),
    Habit(name: 'Workout Push-up', imagePath: 'assets/images/workout.png'),
    Habit(name: 'Latihan Badminton', imagePath: 'assets/images/badminton.png'),
    Habit(name: 'Latihan Football', imagePath: 'assets/images/football.png'),
  ];

  final TextEditingController _controller = TextEditingController();

  // progress sebelumnya (buat animasi progress bar)
  double _lastProgress = 0.0;

  int get _doneCount => _habits.where((h) => h.isDoneToday).length;

  void _addHabit() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text(
            "Tambah Habit",
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          content: TextField(
            controller: _controller,
            decoration: const InputDecoration(
              hintText: "Contoh: Latihan sit-up 20x",
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                _controller.clear();
                Navigator.pop(context);
              },
              child: const Text("Batal"),
            ),
            ElevatedButton(
              onPressed: () {
                final text = _controller.text.trim();
                if (text.isNotEmpty) {
                  setState(() {
                    _habits.add(
                      Habit(name: text, imagePath: 'assets/images/workout.png'),
                    );
                  });
                }
                _controller.clear();
                Navigator.pop(context);
              },
              child: const Text("Simpan"),
            ),
          ],
        );
      },
    );
  }

  void _resetToday() {
    setState(() {
      for (var h in _habits) {
        h.isDoneToday = false;
      }
      _lastProgress = 0.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final total = _habits.length;
    final done = _doneCount;
    final progress = total == 0 ? 0.0 : done / total;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // ====================== HEADER ======================
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // title + reset
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Sport Habit 👟",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      IconButton(
                        onPressed: _resetToday,
                        icon: const Icon(Icons.refresh_rounded),
                        tooltip: 'Reset hari ini',
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "List latihan olahraga anime favorit kamu.",
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 14),

                  // ======= CARD PROGRESS DENGAN ANIMASI =======
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 16,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: TweenAnimationBuilder<double>(
                      tween: Tween<double>(begin: _lastProgress, end: progress),
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.easeOutQuad,
                      onEnd: () {
                        _lastProgress = progress;
                      },
                      builder: (context, value, _) {
                        final percent = (value * 100).round();

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Progress hari ini",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 8),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "$done / $total habit selesai",
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),

                                // CHIP PERSEN + PETIR DI KANAN
                                Transform.scale(
                                  scale: value > 0 ? 1.05 : 1.0,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFEDE4FF),
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.bolt_rounded,
                                          size: 16,
                                          color: Colors.purpleAccent.shade400,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          "$percent%",
                                          style: const TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w700,
                                            color: Color(0xFF6B21A8),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),

                            // progress bar
                            ClipRRect(
                              borderRadius: BorderRadius.circular(999),
                              child: LinearProgressIndicator(
                                value: value,
                                minHeight: 8,
                                backgroundColor: cs.primary.withOpacity(0.1),
                                valueColor: AlwaysStoppedAnimation(cs.primary),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // ================== LIST CARD OLAHRAGA ==================
            Expanded(
              child: _habits.isEmpty
                  ? const Center(
                      child: Text(
                        "Belum ada habit.\nTekan tombol + untuk menambah.",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 16),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
                      itemCount: _habits.length,
                      itemBuilder: (context, index) {
                        final habit = _habits[index];

                        return GestureDetector(
                          onTap: () {
                            // BUKA HALAMAN DETAIL
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => HabitDetailPage(
                                  habit: habit,
                                  onToggleToday: () {
                                    setState(() {});
                                  },
                                ),
                              ),
                            );
                          },
                          child: HabitTile(
                            habit: habit,
                            onChanged: (value) {
                              setState(() {
                                habit.isDoneToday = value ?? false;
                              });
                            },
                            onDelete: () {
                              setState(() {
                                _habits.removeAt(index);
                              });
                            },
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),

      // ================== TOMBOL TAMBAH ==================
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: _addHabit,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
            ),
            icon: const Icon(Icons.add_rounded),
            label: const Text(
              "Tambah Habit",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../models/habit.dart';

class HabitTile extends StatelessWidget {
  final Habit habit;
  final ValueChanged<bool?> onChanged;
  final VoidCallback onDelete;

  const HabitTile({
    super.key,
    required this.habit,
    required this.onChanged,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDone = habit.isDoneToday;

    return AnimatedScale(
      scale: isDone ? 1.02 : 1.0,
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOut,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 18,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          children: [
            // GAMBAR DI KIRI
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: SizedBox(
                width: 90,
                height: 110,
                child: Image.asset(habit.imagePath, fit: BoxFit.cover),
              ),
            ),
            const SizedBox(width: 12),

            // TEKS DI TENGAH
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          habit.name,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            decoration: isDone
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: cs.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          "SPORT",
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: cs.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    isDone
                        ? "Quest hari ini selesai 🎉"
                        : "Belum dikerjakan • Tap lingkaran buat ceklis",
                    style: TextStyle(
                      fontSize: 12,
                      color: isDone
                          ? Colors.green
                          : Colors.grey.withOpacity(0.85),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 4),

            // CHECKBOX + PETIR + DELETE DI KANAN
            Column(
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    // GLOW PETIR – muncul sebentar saat isDone = true
                    AnimatedOpacity(
                      opacity: isDone ? 1 : 0,
                      duration: const Duration(milliseconds: 220),
                      child: AnimatedScale(
                        scale: isDone ? 1.4 : 0.8,
                        duration: const Duration(milliseconds: 220),
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              colors: [
                                Colors.purpleAccent.withOpacity(0.7),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                    // ICON PETIR
                    AnimatedOpacity(
                      opacity: isDone ? 1 : 0,
                      duration: const Duration(milliseconds: 200),
                      child: Icon(
                        Icons.bolt_rounded,
                        size: 20,
                        color: Colors.purpleAccent.shade400,
                      ),
                    ),

                    // CHECKBOX
                    InkWell(
                      onTap: () => onChanged(!isDone),
                      borderRadius: BorderRadius.circular(999),
                      child: Container(
                        height: 26,
                        width: 26,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isDone
                                ? cs.primary
                                : Colors.grey.withOpacity(0.6),
                            width: 2,
                          ),
                          color: isDone
                              ? cs.primary.withOpacity(0.15)
                              : Colors.white,
                        ),
                        child: isDone
                            ? Icon(
                                Icons.check_rounded,
                                size: 18,
                                color: cs.primary,
                              )
                            : const SizedBox.shrink(),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                IconButton(
                  icon: const Icon(Icons.delete_outline_rounded),
                  color: Colors.grey.shade500,
                  onPressed: onDelete,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class Habit {
  String name;
  String imagePath;
  bool isDoneToday;

  Habit({
    required this.name,
    required this.imagePath,
    this.isDoneToday = false,
  });
}

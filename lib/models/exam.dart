class Exam {
  const Exam({
    required this.subjectName,
    required this.dateTime,
    required this.rooms,
  });

  final String subjectName;
  final DateTime dateTime;
  final List<String> rooms;
}

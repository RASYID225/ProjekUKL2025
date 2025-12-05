// lib/models/book.dart
class BookModel {
  int id;
  String title;
  String publisher;
  double rating;
  String coverPath;
  String synopsis;
  String status;

  BookModel({
    required this.id,
    required this.title,
    required this.publisher,
    required this.rating,
    required this.coverPath,
    required this.synopsis,
    required this.status,
  });
}
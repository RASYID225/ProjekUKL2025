// lib/controllers/book_controller.dart
import 'package:aplikasiku_diwi/Models/Models_book.dart';

class BookController {
  final List<BookModel> books = [
    BookModel(
      id: 1,
      title: "Pemrograman Dart & Flutter",
      publisher: "Elex Media Komputindo",
      rating: 4.5,
      coverPath: "assets/images/buku2.png",
      synopsis: "Buku ini membahas dasar-dasar pemrograman Dart dan Flutter untuk pemula.",
      status: "Available",
    ),
    BookModel(
      id: 2,
      title: "Belajar Mobile Development",
      publisher: "Informatika Bandung",
      rating: 4.0,
      coverPath: "assets/images/buku1.png",
      synopsis: "Mengenal arsitektur mobile dan pengembangan aplikasi Android/iOS.",
      status: "Available",
    ),
    BookModel(
      id: 3,
      title: "Flutter Advanced",
      publisher: "DigiPress",
      rating: 4.8,
      coverPath: "assets/images/buku2.png",
      synopsis: "Materi lanjutan untuk membangun aplikasi kompleks dengan state management.",
      status: "Available",
    ),
  ];
}
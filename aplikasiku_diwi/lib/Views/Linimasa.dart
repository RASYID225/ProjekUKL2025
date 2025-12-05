// lib/views/linimasa_view.dart
import 'package:aplikasiku_diwi/Controllers/Book_Controllers.dart';
import 'package:aplikasiku_diwi/Modals/Modal_Widget.dart';
import 'package:aplikasiku_diwi/Models/Models_book.dart';
import 'package:aplikasiku_diwi/Widget/Book_DetailScreen.dart';
import 'package:aplikasiku_diwi/Widget/Navbar.dart';
import 'package:flutter/material.dart';

class LinimasaView extends StatefulWidget {
  const LinimasaView({super.key});

  @override
  State<LinimasaView> createState() => _LinimasaViewState();
}

class _LinimasaViewState extends State<LinimasaView> {
  final formKey = GlobalKey<FormState>();
  final BookController bookController = BookController();
  TextEditingController titleController = TextEditingController();
  TextEditingController publisherController = TextEditingController();
  TextEditingController ratingController = TextEditingController();
  TextEditingController coverController = TextEditingController();
  TextEditingController synopsisController = TextEditingController();
  TextEditingController statusController = TextEditingController();

  List<String> buttonChoice = ["Update", "Hapus"];
  List<BookModel>? books;
  int? currentBookId;

  void getBooks() {
    setState(() {
      books = bookController.books;
    });
  }

  @override
  void initState() {
    super.initState();
    getBooks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.brown,
        automaticallyImplyLeading: false,
        title: Text("Linimasa"),
        actions: [
          IconButton(
            onPressed: () {
              currentBookId = null;
              titleController.clear();
              publisherController.clear();
              ratingController.clear();
              coverController.clear();
              synopsisController.clear();
              statusController.clear();
              ModalWidget().showFullModal(context, addItem(null));
            },
            icon: Icon(Icons.add),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: books?.length ?? 0,
        itemBuilder: (context, index) {
          var book = books![index];
          return Card(
            margin: EdgeInsets.all(12),
            child: ListTile(
              leading: Image.asset(
                book.coverPath,
                width: 60,
                height: 80,
                fit: BoxFit.cover,
              ),
              title: Text(book.title),
              subtitle: Text(book.publisher),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  PopupMenuButton<String>(
                    onSelected: (value) {
                      if (value == "Update") {
                        currentBookId = book.id;
                        titleController.text = book.title;
                        publisherController.text = book.publisher;
                        ratingController.text = book.rating.toString();
                        coverController.text = book.coverPath;
                        synopsisController.text = book.synopsis;
                        statusController.text = book.status;
                        ModalWidget().showFullModal(context, addItem(index));
                      } else if (value == "Hapus") {
                        books!.removeWhere((item) => item.id == book.id);
                        getBooks();
                      }
                    },
                    itemBuilder: (BuildContext context) {
                      return buttonChoice.map((choice) {
                        return PopupMenuItem<String>(
                          value: choice,
                          child: Text(choice),
                        );
                      }).toList();
                    },
                  ),
                ],
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => BookDetailScreen(book: book),
                  ),
                );
              },
            ),
          );
        },
      ),
      bottomNavigationBar: MyNavbar(2),
    );
  }

  Widget addItem(int? index) {
    return Container(
      padding: EdgeInsets.all(16),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              controller: titleController,
              decoration: InputDecoration(labelText: "Judul"),
              validator: (value) {
                if (value == null || value.isEmpty) return 'Harus diisi';
                return null;
              },
            ),
            SizedBox(height: 12),
            TextFormField(
              controller: publisherController,
              decoration: InputDecoration(labelText: "Publisher"),
              validator: (value) {
                if (value == null || value.isEmpty) return 'Harus diisi';
                return null;
              },
            ),
            SizedBox(height: 12),
            TextFormField(
              controller: ratingController,
              decoration: InputDecoration(labelText: "Rating (0-5)"),
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value == null || value.isEmpty) return 'Harus diisi';
                if (double.tryParse(value) == null) return 'Harus angka';
                if (double.parse(value) < 0 || double.parse(value) > 5)
                  return 'Rating 0-5';
                return null;
              },
            ),
            SizedBox(height: 12),
            TextFormField(
              controller: coverController,
              decoration: InputDecoration(labelText: "Path Gambar (assets/...)"),
              validator: (value) {
                if (value == null || value.isEmpty) return 'Harus diisi';
                return null;
              },
            ),
            SizedBox(height: 12),
            TextFormField(
              controller: synopsisController,
              maxLines: 3,
              decoration: InputDecoration(labelText: "Sinopsis"),
              validator: (value) {
                if (value == null || value.isEmpty) return 'Harus diisi';
                return null;
              },
            ),
            SizedBox(height: 12),
            TextFormField(
              controller: statusController,
              decoration: InputDecoration(labelText: "Status (Available/Unavailable)"),
              validator: (value) {
                if (value == null || value.isEmpty) return 'Harus diisi';
                return null;
              },
            ),
            SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  if (index != null) {
                    // Update
                    books![index].title = titleController.text;
                    books![index].publisher = publisherController.text;
                    books![index].rating = double.parse(ratingController.text);
                    books![index].coverPath = coverController.text;
                    books![index].synopsis = synopsisController.text;
                    books![index].status = statusController.text;
                  } else {
                    // Tambah baru
                    int newId = books!.length + 1;
                    books!.add(BookModel(
                      id: newId,
                      title: titleController.text,
                      publisher: publisherController.text,
                      rating: double.parse(ratingController.text),
                      coverPath: coverController.text,
                      synopsis: synopsisController.text,
                      status: statusController.text,
                    ));
                  }
                  getBooks();
                  Navigator.pop(context); // Tutup modal
                }
              },
              child: Text("Simpan"),
            ),
          ],
        ),
      ),
    );
  }
}
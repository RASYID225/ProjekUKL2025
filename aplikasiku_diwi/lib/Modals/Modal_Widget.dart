// lib/widgets/modal_widget.dart
import 'package:flutter/material.dart';

class ModalWidget {
  showFullModal(BuildContext context, Widget isi) {
    showGeneralDialog(
      context: context,
      barrierDismissible: false,
      barrierLabel: "Modal",
      transitionDuration: Duration(milliseconds: 500),
      pageBuilder: (_, __, ___) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.white,
            centerTitle: true,
            leading: IconButton(
              icon: Icon(Icons.close, color: Colors.black),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              "Form Buku",
              style: TextStyle(color: Colors.black87, fontSize: 20),
            ),
            elevation: 0.0,
          ),
          backgroundColor: Colors.white.withOpacity(0.90),
          body: Container(
            padding: EdgeInsets.fromLTRB(20, 10, 20, 10),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: Color(0xfff8f8f8), width: 1),
              ),
            ),
            child: isi,
          ),
        );
      },
    );
  }
}
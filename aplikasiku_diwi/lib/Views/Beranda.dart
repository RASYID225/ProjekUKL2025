import 'package:aplikasiku_diwi/Widget/Carousel_widget.dart';
import 'package:aplikasiku_diwi/Widget/Navbar.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class Beranda extends StatelessWidget {
  final List<String> images = [
    'Assets/Images/buku1.png',
    'Assets/Images/buku2.png',
    'Assets/Images/buku3.png',
    'Assets/Images/buku4.png',
    'Assets/Images/buku5.png',
  ];
  final List<String> lastAccessedImages = [
    'Assets/Images/buku1.png',
    'Assets/Images/buku2.png',
    'Assets/Images/buku3.png',
    'Assets/Images/buku4.png',
    'Assets/Images/buku5.png',
  ];

  final List<String> recommendedImages = [
    'Assets/Images/buku1.png',
    'Assets/Images/buku2.png',
    'Assets/Images/buku3.png',
    'Assets/Images/buku4.png',
    'Assets/Images/buku5.png',
  ];

  final List<String> popularImages = [
    'Assets/Images/buku1.png',
    'Assets/Images/buku2.png',
    'Assets/Images/buku3.png',
    'Assets/Images/buku4.png',
    'Assets/Images/buku5.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          'Beranda',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24.0),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SearchBar(hintText: 'Search', onChanged: (value) {}),
            const SizedBox(height: 24.0),
            Container(
              margin: EdgeInsets.all(16.0),
              child: Column(
                children: [
                  CarouselWidget(imageUrls: images),
                  const SizedBox(height: 16.0),
                ],
              ),
            ),
            Text('Terakhir Diakses'),
            const SizedBox(height: 16.0),
            SizedBox(
              height: 150,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: lastAccessedImages.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(right: 12),
                    child: Container(
                      width: 150,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Ganti Icon dengan Image.asset
                          Image.asset(
                            lastAccessedImages[index],
                            width: 200,
                            height: 100,
                            fit: BoxFit.cover,
                          ),
                          SizedBox(height: 8),
                          Text(
                            "Buku Kita",
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Text('Rekomendasi'),
            SizedBox(
              height: 150,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: lastAccessedImages.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(right: 12),
                    child: Container(
                      width: 150,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Ganti Icon dengan Image.asset
                          Image.asset(
                            lastAccessedImages[index],
                            width: 200,
                            height: 100,
                            fit: BoxFit.cover,
                          ),                         
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Text('Populer'),
            SizedBox(
              height: 150,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: lastAccessedImages.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(right: 12),
                    child: Container(
                      width: 150,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Ganti Icon dengan Image.asset
                          Image.asset(
                            lastAccessedImages[index],
                            width: 200,
                            height: 100,
                            fit: BoxFit.cover,
                          ),
                          SizedBox(height: 8),                         
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: MyNavbar(0),
    );
  }
}

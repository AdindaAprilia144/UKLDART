import 'package:flutter/material.dart';
import 'package:ukl_dart/MODEL/model.dart';
import 'package:ukl_dart/VIEW/detail_page.dart';
import 'package:ukl_dart/VIEW/timeline_page.dart';
import 'package:ukl_dart/VIEW/profile_page.dart';
import 'package:ukl_dart/WIDGET/carousel.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final books = initialBooks;

  final peachLight = const Color(0xFFF4DFD3);
  final peach = const Color(0xFFE9C4A8);
  final brownLight = const Color(0xFFD7A073);
  final brownDark = const Color(0xFF8B5A3C);
  final darkText = const Color(0xFF4E2E1E);

  int _currentIndex = 0;

  Widget buildStarRating(double voteAverage) {
    int fullStars = voteAverage.floor();
    return Row(
      children: List.generate(
        fullStars,
        (index) => Icon(Icons.star, size: 16, color: brownDark),
      ),
    );
  }

  Widget _getBody() {
    switch (_currentIndex) {
      case 0:
        return _homeContent();
      case 1:
        return TimelinePage(); // TANPA APPBAR
      case 2:
        return ProfilePage(); // TANPA APPBAR
      default:
        return _homeContent();
    }
  }

  Widget _homeContent() {
    return Column(
      children: [
        // ⬇️ APPBAR KHUSUS HALAMAN HOME
        AppBar(
          backgroundColor: brownDark,
          title: const Text(
            "Home",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
        ),

        // KONTEN HOME
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // SEARCH
                TextField(
                  style: TextStyle(color: darkText),
                  decoration: InputDecoration(
                    hintText: 'Cari buku...',
                    prefixIcon: Icon(Icons.search, color: brownDark),
                    filled: true,
                    fillColor: peach,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: brownLight),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // BANNER
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: AspectRatio(
                    aspectRatio: 16 / 7,
                    child: Image.asset(
                      "assets/header.png",
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // TERAKHIR DIAKSES
                Text(
                  "Terakhir Diakses",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: darkText,
                  ),
                ),
                const SizedBox(height: 12),

                CarouselWidget(books: books),
                const SizedBox(height: 20),

                // REKOMENDASI
                Text(
                  "Rekomendasi",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: darkText,
                  ),
                ),
                const SizedBox(height: 12),

                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: books.map((b) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(10),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => DetailPage(book: b)),
                            );
                          },
                          child: Container(
                            width: 120,
                            decoration: BoxDecoration(
                              color: peachLight,
                              borderRadius: BorderRadius.circular(10),
                              border:
                                  Border.all(color: brownLight.withOpacity(0.6)),
                            ),
                            child: Column(
                              children: [
                                AspectRatio(
                                  aspectRatio: 3 / 4,
                                  child: Image.asset(b.posterPath,
                                      fit: BoxFit.cover),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(6),
                                  child: Column(
                                    children: [
                                      Text(
                                        b.title,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: darkText,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      buildStarRating(b.voteAverage),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),

                const SizedBox(height: 24),

                // POPULER
                Text(
                  "Populer",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: darkText,
                  ),
                ),
                const SizedBox(height: 12),

                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: books.map((b) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(10),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => DetailPage(book: b)),
                            );
                          },
                          child: Container(
                            width: 160,
                            decoration: BoxDecoration(
                              color: peach,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: brownLight),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AspectRatio(
                                  aspectRatio: 3 / 4,
                                  child: Image.asset(b.posterPath,
                                      fit: BoxFit.cover),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        b.title,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: darkText,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        b.publisher,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 12,
                                          color:
                                              darkText.withOpacity(0.7),
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      buildStarRating(b.voteAverage),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),

                const SizedBox(height: 24),
              ],
            ),
          ),
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: peachLight,
      body: _getBody(),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: brownDark,
        unselectedItemColor: brownLight,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.timeline), label: "Linimasa"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

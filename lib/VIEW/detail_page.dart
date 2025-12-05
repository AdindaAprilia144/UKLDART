import 'package:flutter/material.dart';
import 'package:ukl_dart/MODEL/model.dart';
import 'package:ukl_dart/MODEL/borrow_data.dart';

class DetailPage extends StatefulWidget {
  final BookModel book;

  const DetailPage({super.key, required this.book});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  
  /// fungsi untuk membangun bintang sesuai rating
  Widget buildStarRating(double rating) {
    int fullStars = rating.floor();
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        fullStars,
        (i) => const Icon(Icons.star, size: 22, color: Colors.orange),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final book = widget.book;
    final brown = const Color(0xFF8B5A3C);
    final peach = const Color(0xFFF4DFD3);

    return Scaffold(
      backgroundColor: peach,
      appBar: AppBar(
        backgroundColor: brown,
        title: Text(book.title),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// GAMBAR
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(book.posterPath, height: 260),
              ),
            ),

            const SizedBox(height: 20),

            /// CARD INFO UTAMA
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 10,
                    color: Colors.black.withOpacity(0.1),
                    offset: const Offset(0, 4),
                  )
                ],
              ),

              child: Column(
                children: [
                  
                  /// JUDUL
                  Text(
                    book.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  /// PUBLISHER / AUTHOR
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.person, size: 20, color: Colors.brown),
                      const SizedBox(width: 6),
                      Text(
                        book.publisher,
                        style: TextStyle(
                          color: Colors.brown.shade700,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  /// ⭐ RATING BINTANG ⭐
                  buildStarRating(book.voteAverage),

                  const SizedBox(height: 12),

                  /// STATUS
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: book.status == "Available"
                          ? Colors.green.withOpacity(0.15)
                          : Colors.red.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      "Status: ${book.status}",
                      style: TextStyle(
                        color: book.status == "Available"
                            ? Colors.green
                            : Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: 25),

            /// SINOPSIS
            const Text(
              "Sinopsis",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                book.overview,
                textAlign: TextAlign.justify,
                style: const TextStyle(fontSize: 15),
              ),
            ),

            const SizedBox(height: 30),

            /// TOMBOL PINJAM / KEMBALIKAN
            Center(
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    if (book.status == "Available") {
                      book.status = "Borrowed";
                      borrowedBooks.add(book);
                    } else {
                      book.status = "Available";
                      borrowedBooks.remove(book);
                    }
                  });

                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: book.status == "Available"
                      ? Color(0xFF4E2E1E)
                      : const Color.fromARGB(255, 141, 28, 17),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(
                  book.status == "Available"
                      ? "Pinjam Buku"
                      : "Kembalikan Buku",
                  style: const TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

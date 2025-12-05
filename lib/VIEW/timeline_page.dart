import 'package:flutter/material.dart';
import 'package:ukl_dart/MODEL/model.dart';
import 'detail_page.dart';

class TimelinePage extends StatefulWidget {
  @override
  State<TimelinePage> createState() => _TimelinePageState();
}

class _TimelinePageState extends State<TimelinePage> {
  final peach = const Color(0xFFE9C4A8);
  final brown = const Color(0xFF8B5A3C);
  final peachLight = const Color(0xFFF4DFD3);

  List<BookModel> books = [...initialBooks];

  // tambah buku
  void _addBook() {
    TextEditingController title = TextEditingController();
    TextEditingController overview = TextEditingController();
    TextEditingController publisher = TextEditingController();
    TextEditingController status = TextEditingController();

    double currentRating = 0;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setStateDialog) => AlertDialog(
          title: const Text("Tambah Buku"),
          content: SingleChildScrollView(
            child: Column(
              children: [
                buildInput(title, "Judul"),
                buildInput(overview, "Overview"),
                buildInput(publisher, "Publisher"),
                buildInput(status, "Status"),
                const SizedBox(height: 10),
                const Text("Rating", style: TextStyle(fontSize: 16)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (i) {
                    int star = i + 1;
                    return GestureDetector(
                      onTap: () {
                        setStateDialog(() {
                          currentRating = star.toDouble();
                        });
                      },
                      child: Icon(
                        Icons.star,
                        color:
                            star <= currentRating ? Colors.orange : Colors.grey,
                      ),
                    );
                  }),
                )
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Batal"),
            ),
            ElevatedButton(
              onPressed: () {
                if (title.text.isEmpty ||
                    overview.text.isEmpty ||
                    publisher.text.isEmpty ||
                    status.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Semua field wajib diisi!"),
                      backgroundColor: Colors.red,
                    ),
                  );
                  return;
                }

                setState(() {
                  books.add(
                    BookModel(
                      id: books.length + 100,
                      title: title.text,
                      overview: overview.text,
                      publisher: publisher.text,
                      status: status.text,
                      voteAverage: currentRating,
                      posterPath: "assets/images/default.png",
                    ),
                  );
                });

                Navigator.pop(context);
              },
              child: const Text("Tambah"),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildInput(TextEditingController c, String label) {
    return TextField(
      controller: c,
      decoration: InputDecoration(labelText: label),
    );
  }

  
  //KONFIRMASI HAPUS
  void _confirmDelete(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Konfirmasi"),
        content: const Text("Apakah Anda yakin ingin menghapus buku ini?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF4E2E1E)),
            onPressed: () {
              Navigator.pop(context); // tutup dialog
              _deleteBook(index);
            },
            child: const Text("Hapus", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _deleteBook(int index) {
    setState(() => books.removeAt(index));
  }

  // UPDATE + VALIDATOR
  void _updateBook(int index) {
    final book = books[index];

    TextEditingController title = TextEditingController(text: book.title);
    TextEditingController overview = TextEditingController(text: book.overview);
    TextEditingController publisher =
        TextEditingController(text: book.publisher);
    TextEditingController status = TextEditingController(text: book.status);

    double currentRating = book.voteAverage;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setStateDialog) => AlertDialog(
          title: const Text("Update Buku"),
          content: SingleChildScrollView(
            child: Column(
              children: [
                buildInput(title, "Judul"),
                buildInput(overview, "Overview"),
                buildInput(publisher, "Publisher"),
                buildInput(status, "Status"),
                const SizedBox(height: 10),
                const Text("Rating"),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (i) {
                    int star = i + 1;
                    return GestureDetector(
                      onTap: () {
                        setStateDialog(() {
                          currentRating = star.toDouble();
                        });
                      },
                      child: Icon(
                        Icons.star,
                        color:
                            star <= currentRating ? Colors.orange : Colors.grey,
                      ),
                    );
                  }),
                )
              ],
            ),
          ),

          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Batal"),
            ),
            ElevatedButton(
              onPressed: () {
                if (title.text.isEmpty ||
                    overview.text.isEmpty ||
                    publisher.text.isEmpty ||
                    status.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                          "Tidak dapat mengupdate, semua field wajib diisi!"),
                      backgroundColor: Colors.red,
                    ),
                  );
                  return;
                }

                setState(() {
                  books[index] = BookModel(
                    id: book.id,
                    title: title.text,
                    overview: overview.text,
                    publisher: publisher.text,
                    status: status.text,
                    voteAverage: currentRating,
                    posterPath: book.posterPath,
                  );
                });

                Navigator.pop(context);
              },
              child: const Text("Simpan"),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildStar(double rating) {
    return Row(
      children: List.generate(
        rating.floor(),
        (_) => const Icon(Icons.star, size: 16, color: Colors.orange),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: peachLight,
      appBar: AppBar(
        backgroundColor: brown,
        title: const Text(
          "Linimasa",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: _addBook,
            icon: const Icon(Icons.add),
          )
        ],
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: books.length,
        itemBuilder: (context, i) {
          final b = books[i];

          return Card(
            color: peach,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: InkWell(
                onTap: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => DetailPage(book: b)),
                  );
                  setState(() {});
                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    b.posterPath,
                    width: 60,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              title: Text(
                b.title,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(b.publisher),
                  buildStar(b.voteAverage),
                  Text("Status: ${b.status}"),
                ],
              ),

              trailing: PopupMenuButton(
                onSelected: (value) {
                  if (value == "update") _updateBook(i);
                  if (value == "delete") _confirmDelete(i); 
                },
                itemBuilder: (_) => const [
                  PopupMenuItem(value: "update", child: Text("Update")),
                  PopupMenuItem(value: "delete", child: Text("Delete")),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

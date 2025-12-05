import 'package:flutter/material.dart';
import 'package:ukl_dart/MODEL/model.dart';
import 'detail_page.dart';
import 'login_page.dart';

class ProfilePage extends StatefulWidget {
  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String userName = "Adinda Aprilia";
  String userEmail = "aaprilia169@gmail.com";

  // EDIT PROFIL
  void _editProfile(BuildContext context) {
    final nameController = TextEditingController(text: userName);
    final emailController = TextEditingController(text: userEmail);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Profil"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Nama"),
            ),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: "Email"),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                userName = nameController.text;
                userEmail = emailController.text;
              });
              Navigator.pop(context);
            },
            child: const Text("Simpan"),
          ),
        ],
      ),
    );
  }

  // LOGOUT
  void _logout(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Logout"),
        content: const Text("Apakah kamu yakin ingin logout?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF4E2E1E)),
            child: const Text("Logout"),
            onPressed: () {
              Navigator.pop(context);

              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => LoginPage()),
                (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget buildStarRating(double voteAverage) {
    int fullStars = voteAverage.floor();
    return Row(
      children: List.generate(
        fullStars,
        (_) => const Icon(Icons.star, size: 16, color: Color(0xFF4E2E1E)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final borrowedBooks =
        initialBooks.where((b) => b.status == "Borrowed").toList();

    final brown = const Color(0xFF8B5A3C);
    final peach = const Color(0xFFF4DFD3);
    final peachCard = const Color(0xFFE9C4A8);
    final darkText = const Color(0xFF4E2E1E);

    return Scaffold(
      backgroundColor: peach,
      appBar: AppBar(
        title: const Text(
          "PROFIL",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: brown,
      ),

      // *** FIX ANTI OVERFLOW ***
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // FOTO PROFIL
              CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage("assets/pp.jpeg"),
              ),

              const SizedBox(height: 12),

              // NAMA
              Text(
                userName,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              // EMAIL
              Text(
                userEmail,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 10),

              // EDIT PROFIL BUTTON
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: brown,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () => _editProfile(context),
                child: const Text("Edit Profil"),
              ),

              const SizedBox(height: 10),

              // SETTING BUTTON
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4E2E1E),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Menu setting masih dalam pengembangan"),
                      backgroundColor: Colors.grey,
                    ),
                  );
                },
                child: const Text("Setting"),
              ),

              const SizedBox(height: 10),

              // LOGOUT
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4E2E1E),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () => _logout(context),
                child: const Text("Logout"),
              ),

              const SizedBox(height: 25),

              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Riwayat Peminjaman",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: brown,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // *** FIX BAGIAN LIST BIAR TIDAK OVERFLOW ***
              SizedBox(
                height: 260, // tinggi cukup untuk gambar + text
                child: borrowedBooks.isEmpty
                    ? const Center(
                        child: Text(
                          "Tidak ada buku yang sedang dipinjam",
                          style: TextStyle(fontSize: 14),
                        ),
                      )
                    : ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: borrowedBooks.length,
                        itemBuilder: (_, i) {
                          final b = borrowedBooks[i];
                          return Padding(
                            padding: const EdgeInsets.only(right: 12),
                            child: InkWell(
                              onTap: () async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => DetailPage(book: b),
                                  ),
                                );
                                setState(() {});
                              },
                              child: Container(
                                width: 150,
                                decoration: BoxDecoration(
                                  color: peachCard,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    ClipRRect(
                                      borderRadius: const BorderRadius.vertical(
                                          top: Radius.circular(12)),
                                      child: Image.asset(
                                        b.posterPath,
                                        height: 160,
                                        width: 150,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(10),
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
                                          Text(
                                            b.publisher,
                                            style: TextStyle(
                                              color:
                                                  darkText.withOpacity(0.6),
                                            ),
                                          ),
                                          buildStarRating(b.voteAverage),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

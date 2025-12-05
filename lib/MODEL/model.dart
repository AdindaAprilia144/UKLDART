class BookModel {
  final int id;
  final String title;
  final String overview;
  final String publisher;
  String status;
  double voteAverage;
  final String posterPath;

  BookModel({
    required this.id,
    required this.title,
    required this.overview,
    required this.publisher,
    required this.status,
    required this.voteAverage,
    required this.posterPath,
  });
}

List<BookModel> initialBooks = [
  BookModel(
    id: 1,
    title: "Pulang",
    overview: "Seorang jurnalis menemukan misteri hilangnya para warga setelah senja tiba. Ia harus mengungkap rahasia gelap yang tersembunyi di balik cahaya keemasan kota tersebut.",
    publisher: "Karima Ifha",
    status: "Available",
    voteAverage: 4.5,
    posterPath: "assets/pulang.jpg",
  ),
  BookModel(
    id: 2,
    title: "Rinjani",
    overview: "Seorang pianis yang kehilangan pendengaran menemukan cara baru untuk “mendengar” melalui getaran dan warna, sambil jatuh cinta pada seorang pelukis misterius.",
    publisher: "Nabila N Harris",
    status: "Available",
    voteAverage: 5.0,
    posterPath: "assets/rinjani.jpg",
  ),
  BookModel(
  id: 3,
  title: "Senja",
  overview: "Dunia mengalami kepunahan tanaman. Seorang gadis menemukan taman rahasia yang masih hidup dan harus menjaganya dari orang-orang yang ingin mengeksploitasinya.",
  publisher: "Nabila N Harris",
  status: "Available",
  voteAverage: 4.0,
  posterPath: "assets/senja.webp",
),
  BookModel(
  id: 4,
  title: "Taman Bunga",
  overview: "Pendaki gunung menemukan sebuah buku catatan kuno yang membawanya pada perjalanan spiritual dan sejarah hilangnya seorang pendaki 50 tahun lalu.",
  publisher: "Yusra",
  status: "Available",
  voteAverage: 4.5,
  posterPath: "assets/taman.jpg",
),
  BookModel(
  id: 5,
  title: "Lorong Sejarah",
  overview: "Seorang siswa menemukan lorong tersembunyi di sekolahnya yang membawa ke masa lalu. Ia harus memperbaiki satu kesalahan besar agar masa depan tidak hancur.",
  publisher: "Nabila N Harris",
  status: "Available",
  voteAverage: 4.0,
  posterPath: "assets/lorong.webp",
),
  BookModel(
  id: 6,
  title: "Cerita Dibalik Jendela",
  overview: "Dua orang asing yang sering bertemu di kedai kopi yang sama merasakan koneksi kuat, namun masing-masing menyimpan trauma masa lalu yang menghalangi mereka.",
  publisher: "Nabila N Harris",
  status: "Available",
  voteAverage: 5.0,
  posterPath: "assets/jendela.jpg",
),
  BookModel(
  id: 7,
  title: "Jejak Pena Diatas Awan",
  overview: "Seorang anak yatim menemukan jam tua yang dapat membekukan waktu. Namun setiap penggunaan jam itu memiliki harga yang harus dibayar.",
  publisher: "Nabila N Harris",
  status: "Borrowed", 
  voteAverage: 3.0,
  posterPath: "assets/jejakawan.webp",
),
];


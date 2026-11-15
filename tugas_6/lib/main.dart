import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

final List<Map<String, String>> bukuData = [
  {
    'title': 'Bumi',
    'image': 'assets/images/bumi.jpg',
    'deskripsi':
        'Bumi adalah buku pertama dari serial Bumi karya Tere Liye. Tokoh utamanya adalah Raib, remaja 15 tahun yang tampak biasa saja, padahal ia punya kemampuan istimewa: bisa menghilang. Bersama dua temannya, Seli dan Ali, Raib mulai mengetahui bahwa ada dunia paralel selain dunia yang kita tinggali. Petualangan mereka dimulai dari sini.',
  },
  {
    'title': 'Bulan',
    'image': 'assets/images/bulan.jpg',
    'deskripsi':
        'Bulan melanjutkan petualangan Raib, Seli, dan Ali di dunia paralel. Setelah mengetahui rahasia kemampuan Raib, mereka kembali menjelajahi dunia lain dengan bahaya yang lebih besar. Seli mulai menunjukkan kekuatannya, dan persahabatan ketiganya diuji dalam perjalanan ini.',
  },
  {
    'title': 'Matahari',
    'image': 'assets/images/matahari.jpg',
    'deskripsi':
        'Matahari adalah buku ketiga dalam serial Bumi. Raib, Seli, dan Ali melakukan perjalanan baru yang membawa mereka ke tempat-tempat asing dengan rahasia yang semakin dalam. Di sini kemampuan mereka bertiga semakin berkembang, begitu pula tantangan yang harus dihadapi.',
  },
  {
    'title': 'Bintang',
    'image': 'assets/images/bintang.jpg',
    'deskripsi':
        'Bintang adalah buku keempat dalam serial Bumi. Petualangan Raib, Seli, dan Ali berlanjut ke dunia paralel lainnya, dengan misteri baru dan musuh yang tidak mudah dikalahkan. Cerita semakin luas dan menghubungkan banyak peristiwa dari buku-buku sebelumnya.',
  },
  {
    'title': 'Ceros dan Batozar',
    'image': 'assets/images/ceros dan batozar.jpg',
    'deskripsi':
        'Ceros dan Batozar masih bagian dari serial Bumi. Buku ini membawa Raib, Seli, dan Ali ke petualangan baru yang penuh teka-teki, dengan tokoh-tokoh baru yang ikut memperluas dunia cerita serial ini.',
  },
  {
    'title': 'Komet',
    'image': 'assets/images/komet.jpg',
    'deskripsi':
        'Komet adalah lanjutan serial Bumi yang menghadirkan petualangan baru bagi Raib, Seli, dan Ali. Mereka kembali menghadapi bahaya di dunia paralel, sambil menjaga persahabatan dan saling melindungi.',
  },
  {
    'title': 'Komet Minor',
    'image': 'assets/images/komet minor.jpg',
    'deskripsi':
        'Komet Minor melanjutkan kisah dari buku Komet. Ketiga tokoh utama kembali menempuh perjalanan penuh tantangan, dengan rahasia-rahasia baru yang terungkap satu per satu.',
  },
  {
    'title': 'Selena',
    'image': 'assets/images/selena.jpg',
    'deskripsi':
        'Selena adalah bagian dari serial Bumi yang berfokus pada tokoh Miss Selena, guru misterius yang sudah dikenal sejak buku pertama. Pembaca diajak mengenal latar belakang dan perjalanan hidupnya lebih dalam.',
  },
  {
    'title': 'Nebula',
    'image': 'assets/images/nebula.jpg',
    'deskripsi':
        'Nebula adalah lanjutan serial Bumi dengan petualangan yang makin luas. Raib, Seli, dan Ali kembali bersama menghadapi ancaman baru dan menjelajahi tempat-tempat yang belum pernah mereka datangi.',
  },
  {
    'title': 'Si Putih',
    'image': 'assets/images/siputih.jpg',
    'deskripsi':
        'Si Putih adalah salah satu buku dalam serial Bumi yang menghadirkan kisah dan karakter baru di tengah dunia paralel yang sudah dikenal pembaca, dengan nuansa petualangan khas Tere Liye.',
  },
  {
    'title': 'Lumpu',
    'image': 'assets/images/lumpu.jpg',
    'deskripsi':
        'Lumpu adalah salah satu volume terbaru dalam serial Bumi. Buku ini melanjutkan petualangan di dunia paralel dengan konflik dan rahasia baru bagi para tokohnya.',
  },
];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Data Buku',
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Serial Bumi',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
          ),
          foregroundColor: Colors.black,
          backgroundColor: Colors.blueAccent,
          centerTitle: true,
          leading: const Icon(Icons.book_online_outlined, size: 30),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.list), text: 'List View'),
              Tab(icon: Icon(Icons.grid_on), text: 'Grid View'),
            ],
          ),
        ),
        body: TabBarView(children: [buildListView(), buildGridView()]),
      ),
    );
  }
}

// Widget gambar sampul. Jika URL kosong atau gagal dimuat, tampil ikon buku.
class CoverImage extends StatelessWidget {
  final String url;
  final double? width;
  final double? height;
  final BoxFit fit;

  const CoverImage({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
  });

  Widget _placeholder() {
    return Container(
      width: width,
      height: height,
      color: Colors.blueGrey,
      child: const Icon(Icons.menu_book, size: 40, color: Colors.white),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (url.isEmpty) return _placeholder();
    return Image.network(
      url,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) => _placeholder(),
    );
  }
}

// Fungsi untuk berpindah ke halaman detail saat item diklik
void bukaDetail(BuildContext context, Map<String, String> item) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => DetailPage(
        title: item['title']!,
        image: item['image']!,
        deskripsi: item['deskripsi']!,
      ),
    ),
  );
}

Widget buildListView() {
  return ListView.builder(
    itemCount: bukuData.length,
    itemBuilder: (context, index) {
      final item = bukuData[index];
      return Card(
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: ListTile(
          leading: SizedBox(
            width: 50,
            height: 70,
            child: CoverImage(url: item['image']!),
          ),
          title: Text(item['title']!),
          subtitle: Text('Serial Bumi - Buku ke-${index + 1}'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => bukaDetail(context, item),
        ),
      );
    },
  );
}

Widget buildGridView() {
  return GridView.builder(
    itemCount: bukuData.length,
    padding: const EdgeInsets.all(12),
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 3,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      childAspectRatio: 0.65,
    ),
    itemBuilder: (context, index) {
      final item = bukuData[index];
      return Card(
        elevation: 5,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => bukaDetail(context, item),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: CoverImage(url: item['image']!)),
              Padding(
                padding: const EdgeInsets.all(9),
                child: Text(
                  item['title']!,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 10,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

class DetailPage extends StatelessWidget {
  final String title;
  final String image;
  final String deskripsi;

  const DetailPage({
    super.key,
    required this.title,
    required this.image,
    required this.deskripsi,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Detail Buku $title',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        foregroundColor: Colors.black,
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CoverImage(url: image, height: 200, fit: BoxFit.contain),
            const SizedBox(height: 20),
            Text(
              title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(deskripsi, textAlign: TextAlign.justify),
          ],
        ),
      ),
    );
  }
}
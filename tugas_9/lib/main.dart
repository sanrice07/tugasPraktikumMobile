import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:tugas_9/auth_service.dart';
import 'package:tugas_9/firebase_options.dart';
import 'package:tugas_9/home_page.dart';
import 'package:tugas_9/login_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const AplikasiSaya());
}

class AplikasiSaya extends StatelessWidget {
  const AplikasiSaya({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Autentikasi Firebase',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: GerbangAuth(),
    );
  }
}

// Menentukan halaman yang tampil berdasarkan status login
class GerbangAuth extends StatelessWidget {
  GerbangAuth({super.key});

  final LayananAuth _layanan = LayananAuth();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: _layanan.statusPengguna,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.data != null) {
          return const HalamanBeranda();
        }

        return const HalamanMasuk();
      },
    );
  }
}
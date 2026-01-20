import 'package:flutter/material.dart';
import 'matakuliah_view.dart';
import 'jadwal_view.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('App2310020093'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.book), text: 'Matakuliah'),
              Tab(icon: Icon(Icons.schedule), text: 'Jadwal'),
            ],
          ),
        ),
        body: TabBarView(          // ← PASTIKAN TIDAK ADA 'const' DI SINI!
          children: [              // ← TIDAK ADA 'const' DI SINI
            MatakuliahView(),      // ← TIDAK ADA 'const' DI SINI
            JadwalView(),          // ← TIDAK ADA 'const' DI SINI
          ],
        ),
      ),
    );
  }
}
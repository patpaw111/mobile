import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:projek/providers/home_provider.dart';
import 'package:projek/screens/dashboard_screen.dart';
import 'package:projek/screens/mahasiswa/mahasiswa_add_screen.dart';
import 'package:projek/screens/mahasiswa/mahasiswa_screen.dart';
import 'package:projek/screens/dosen/dosen_screen.dart';
import 'package:projek/screens/dosen/dosen_add_screen.dart';
// import 'package:riverpod_project/providers/home_provider.dart';
// import 'package:riverpod_project/screens/dashboard_screen.dart';
// import 'package:riverpod_project/screens/mahasiswa/mahasiswa_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final HomeController = ref.watch(HomeProvider);
    return DashboardAdmin();
  }
}

final indexProvider = StateProvider<int>((ref) => 0);

class DashboardAdmin extends ConsumerWidget {
  const DashboardAdmin({super.key});

  @override
  Widget build(BuildContext context, WidgetRef 
  ref) {
    final _index = ref.watch(indexProvider);

    // ini tambah
    List<Map> _fragment = [
      {
        'title': 'Halaman Utama',
        'body' : DashboardScreen(),
        'add' : MahasiswaAddScreen()
      },
      {
        'title': 'Mahasiswa',
        'body' : MahasiswaScreen(),
        'add' : MahasiswaAddScreen()
      },
      {
        'title': 'Dosen',
        'body' : DosenScreen(),
        'add' : DosenAddScreen()
      }
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text(_fragment[_index]
        ['title']),
        backgroundColor: Colors.teal,
        actions: [
          IconButton(onPressed: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => _fragment[_index]['add'],
                ),
              );
          },
          icon: Icon(Icons.add_circle_outline),
          ),
        ]
      ),
      drawer: drawer(ref,context),
      body: _fragment[_index]['body'],
    );
  }
  Widget drawer(WidgetRef ref, BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: Colors.teal),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Icon(Icons.account_circle, size: 80, color: Colors.white),
                Text(
                  "faqih",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Admin',
                  style: TextStyle(fontSize: 12, color: Colors.white),
                ),
              ],
            ),
          ),
          // ini tambah
          ListTile(
            onTap: () {
              // pergi ke Halaman Utama (index 0)
              ref.read(indexProvider.notifier).state = 0;
              Navigator.pop(context);
            },
            leading: Icon(Icons.home),
            title: Text("Halaman Utama"),
            trailing: Icon(Icons.navigate_next),
            iconColor: Colors.teal,
            textColor: Colors.teal,
          ),
          ListTile(
            onTap: () {
              // Fungsi untuk men tab menuju ke index 1 (Mahasiswa)
              ref.read(indexProvider.notifier).state = 1;
              Navigator.pop(context);
            },
            leading: Icon(Icons.people),
            title: Text("Mahasiswa"),
            trailing: Icon(Icons.navigate_next),
            iconColor: Colors.teal,
            textColor: Colors.teal,
          ),
          ListTile(
            onTap: () {
              ref.read(indexProvider.notifier).state = 2;
              Navigator.pop(context);
            },
            leading: Icon(Icons.school),
            title: Text("Dosen"),
            trailing: Icon(Icons.navigate_next),
            iconColor: Colors.teal,
            textColor: Colors.teal,
          ),
        ],
      ),
    );
  }
  
}
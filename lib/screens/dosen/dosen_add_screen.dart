import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:projek/providers/dosen_provider.dart';

class DosenAddScreen extends ConsumerWidget {
  const DosenAddScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final _formKey = GlobalKey<FormState>();
    final _namaController = TextEditingController();
    final _nidnController = TextEditingController();
    final _prodiController = TextEditingController();
    final _fakultasController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Dosen'),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _namaController,
                decoration: const InputDecoration(labelText: 'Nama'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Nama tidak boleh kosong';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nidnController,
                decoration: const InputDecoration(labelText: 'NIDN'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'NIDN tidak boleh kosong';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _prodiController,
                decoration: const InputDecoration(labelText: 'Prodi'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Prodi tidak boleh kosong';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _fakultasController,
                decoration: const InputDecoration(labelText: 'Fakultas'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Fakultas tidak boleh kosong';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final newDosen = Dosen(
                      id: '',
                      nama: _namaController.text,
                      nidn: _nidnController.text,
                      prodi: _prodiController.text,
                      fakultas: _fakultasController.text,
                    );
                    ref.read(addDosenProvider(newDosen));
                    Navigator.pop(context);
                  }
                },
                child: const Text('Simpan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
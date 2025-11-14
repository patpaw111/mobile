import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:projek/providers/dosen_provider.dart';

class DosenScreen extends ConsumerWidget {
  const DosenScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dosenAsync = ref.watch(dosenListProvider);

    return dosenAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(child: Text('Error: $error')),
      data: (dosenList) {
        if (dosenList.isEmpty) {
          return const Center(child: Text('Tidak ada data dosen'));
        }
        return ListView.builder(
          itemCount: dosenList.length,
          itemBuilder: (context, index) {
            final dosen = dosenList[index];
            return ListTile(
              title: Text(dosen.nama),
              subtitle: Text('${dosen.nidn} - ${dosen.prodi}'),
              trailing: Text(dosen.fakultas),
            );
          },
        );
      },
    );
  }
}
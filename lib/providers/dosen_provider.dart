import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Dosen {
  final String id;
  final String fakultas;
  final String nama;
  final String nidn;
  final String prodi;

  Dosen({
    required this.id,
    required this.fakultas,
    required this.nama,
    required this.nidn,
    required this.prodi,
  });

  factory Dosen.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Dosen(
      id: doc.id,
      fakultas: data['fakultas'] ?? '',
      nama: data['nama'] ?? '',
      nidn: data['nidn'] ?? '',
      prodi: data['prodi'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'fakultas': fakultas,
      'nama': nama,
      'nidn': nidn,
      'prodi': prodi,
    };
  }
}

final dosenCollectionRef = FirebaseFirestore.instance.collection('dosen');

// Provider untuk mendapatkan semua dosen
final dosenListProvider = StreamProvider<List<Dosen>>((ref) {
  return dosenCollectionRef.snapshots().map((snapshot) {
    return snapshot.docs.map((doc) => Dosen.fromFirestore(doc)).toList();
  });
});

// Provider untuk menambah dosen
final addDosenProvider = FutureProvider.family<void, Dosen>((ref, dosen) async {
  await dosenCollectionRef.add(dosen.toMap());
});

// Provider untuk update dosen
final updateDosenProvider =
    FutureProvider.family<void, (String, Dosen)>((ref, params) async {
  final (id, dosen) = params;
  await dosenCollectionRef.doc(id).update(dosen.toMap());
});

// Provider untuk delete dosen
final deleteDosenProvider = FutureProvider.family<void, String>((ref, id) async {
  await dosenCollectionRef.doc(id).delete();
});
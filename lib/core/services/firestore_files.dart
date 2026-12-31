import 'dart:math';
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:jobmanagment/core/errors/failures.dart';

/// Keeps small files in Firestore, which is part of the free Firebase plan.
///
/// A Firestore document holds at most 1 MB, so a file is split into numbered
/// documents under `{path}/parts`. The security rules repeat these limits.
class FirestoreFiles {
  const FirestoreFiles(this._firestore);
  final FirebaseFirestore _firestore;

  static const partSize = 640 * 1024;
  static const maxParts = 8;

  static int partCount(int sizeBytes) => (sizeBytes / partSize).ceil();

  static List<Uint8List> split(Uint8List bytes) => [
    for (var start = 0; start < bytes.length; start += partSize)
      Uint8List.sublistView(bytes, start, min(start + partSize, bytes.length)),
  ];

  /// Joins [parts] in order. Fails if one is missing, so a damaged file is never opened.
  static Uint8List join(List<Uint8List> parts, {required int count}) {
    if (parts.isEmpty || parts.length != count) throw const NotFoundFailure();
    final builder = BytesBuilder(copy: false);
    parts.forEach(builder.add);
    return builder.takeBytes();
  }

  CollectionReference<Map<String, dynamic>> _parts(String path) => _firestore.doc(path).collection('parts');

  /// Runs [write] as one online-only step: either everything is saved or nothing is.
  Future<void> commit(void Function(Transaction tx) write) =>
      _firestore.runTransaction((tx) async => write(tx), timeout: const Duration(minutes: 2));

  void put(Transaction tx, String path, Uint8List bytes) {
    final parts = split(bytes);
    for (final (i, part) in parts.indexed) {
      tx.set(_parts(path).doc('$i'), {'data': Blob(part), 'count': parts.length});
    }
  }

  void remove(Transaction tx, String path, {required int sizeBytes}) {
    for (var i = 0; i < partCount(sizeBytes); i++) {
      tx.delete(_parts(path).doc('$i'));
    }
  }

  Future<Uint8List> read(String path) async {
    final snapshot = await _parts(path).get(const GetOptions(source: Source.server));
    if (snapshot.docs.isEmpty) throw const NotFoundFailure();
    // IDs are single digits, so Firestore already returns the parts in order.
    return join([
      for (final doc in snapshot.docs) (doc.data()['data'] as Blob).bytes,
    ], count: snapshot.docs.first.data()['count'] as int);
  }
}

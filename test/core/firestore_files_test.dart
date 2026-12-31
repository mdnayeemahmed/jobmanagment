import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/services/firestore_files.dart';
import 'package:jobmanagment/features/cv_management/domain/usecases/cv_usecases.dart';

void main() {
  Uint8List file(int size) => Uint8List.fromList(List.generate(size, (i) => i % 251));

  test('splits a file and joins it back unchanged', () {
    for (final size in [1, FirestoreFiles.partSize, FirestoreFiles.partSize + 1, 1500000]) {
      final bytes = file(size);
      final parts = FirestoreFiles.split(bytes);
      expect(parts.length, FirestoreFiles.partCount(size));
      expect(parts.every((p) => p.length <= FirestoreFiles.partSize), isTrue);
      expect(FirestoreFiles.join(parts, count: parts.length), bytes);
    }
  });

  test('the largest allowed CV fits in the allowed number of parts', () {
    expect(FirestoreFiles.partCount(ValidateCvUseCase.maxBytes), FirestoreFiles.maxParts);
  });

  test('refuses a file with a missing part', () {
    final parts = FirestoreFiles.split(file(1500000))..removeLast();
    expect(() => FirestoreFiles.join(parts, count: 3), throwsA(const NotFoundFailure()));
    expect(() => FirestoreFiles.join(const [], count: 0), throwsA(const NotFoundFailure()));
  });
}

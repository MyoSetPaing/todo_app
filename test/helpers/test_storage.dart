import 'dart:io';

import 'package:hive/hive.dart';
import 'package:todo_app/core/storage/encrypted_hive_storage.dart';

const List<int> testEncryptionKey = <int>[
  1,
  2,
  3,
  4,
  5,
  6,
  7,
  8,
  9,
  10,
  11,
  12,
  13,
  14,
  15,
  16,
  17,
  18,
  19,
  20,
  21,
  22,
  23,
  24,
  25,
  26,
  27,
  28,
  29,
  30,
  31,
  32,
];

EncryptedHiveStorage testStorage() {
  return EncryptedHiveStorage(
    encryptionKeyProvider: () async => testEncryptionKey,
  );
}

class TestHiveHost {
  TestHiveHost._(this.directory);

  final Directory directory;

  static TestHiveHost init(String name) {
    final directory = Directory.systemTemp.createTempSync(name);
    Hive.init(directory.path);
    return TestHiveHost._(directory);
  }

  Future<void> deleteBox(String boxName) async {
    if (Hive.isBoxOpen(boxName)) {
      await Hive.box<dynamic>(boxName).close();
    }
    await Hive.deleteBoxFromDisk(boxName);
  }

  Future<void> dispose() async {
    await Hive.close();
    if (directory.existsSync()) {
      await directory.delete(recursive: true);
    }
  }
}

import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive/hive.dart';

abstract final class HiveBoxNames {
  static const String todos = 'todos';
  static const String settings = 'settings';
}

class EncryptedHiveStorage {
  EncryptedHiveStorage({
    FlutterSecureStorage? secureStorage,
    Future<List<int>> Function()? encryptionKeyProvider,
  }) : _secureStorage = secureStorage ?? const FlutterSecureStorage(),
       _encryptionKeyProvider = encryptionKeyProvider;

  static const String _hiveEncryptionKey = 'hive_encryption_key';

  final FlutterSecureStorage _secureStorage;
  final Future<List<int>> Function()? _encryptionKeyProvider;

  Future<Box<dynamic>> openBox(String name) async {
    final encryptionKey = await _readEncryptionKey();

    return Hive.openBox<dynamic>(
      name,
      encryptionCipher: HiveAesCipher(encryptionKey),
    );
  }

  Future<List<int>> _readEncryptionKey() async {
    final keyProvider = _encryptionKeyProvider;
    if (keyProvider != null) {
      return keyProvider();
    }

    final existingKey = await _secureStorage.read(key: _hiveEncryptionKey);
    if (existingKey != null) {
      return base64Url.decode(existingKey);
    }

    final key = Hive.generateSecureKey();
    return _writeEncryptionKey(key);
  }

  Future<List<int>> _writeEncryptionKey(List<int> key) async {
    try {
      await _secureStorage.write(
        key: _hiveEncryptionKey,
        value: base64UrlEncode(key),
      );
      return key;
    } on PlatformException catch (error) {
      if (error.code != '-25299') {
        rethrow;
      }

      final existingKey = await _secureStorage.read(key: _hiveEncryptionKey);
      if (existingKey != null) {
        return base64Url.decode(existingKey);
      }

      await _secureStorage.delete(key: _hiveEncryptionKey);
      await _secureStorage.write(
        key: _hiveEncryptionKey,
        value: base64UrlEncode(key),
      );
      return key;
    }
  }
}

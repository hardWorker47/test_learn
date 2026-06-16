import 'dart:io';

import 'package:path_provider/path_provider.dart';

class NameFileStorage {
  static const Duration _storageDelay = Duration(seconds: 3);

  Future<File> _getFile() async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}/saved_name.txt');
  }

  Future<void> saveName(String name) async {
    await Future<void>.delayed(_storageDelay);
    final file = await _getFile();
    await file.writeAsString(name);
  }

  Future<String> readName() async {
    await Future<void>.delayed(_storageDelay);
    final file = await _getFile();
    if (!await file.exists()) {
      return '';
    }
    return file.readAsString();
  }

  Future<void> clearName() async {
    await Future<void>.delayed(_storageDelay);
    final file = await _getFile();
    if (await file.exists()) {
      await file.writeAsString('');
    }
  }
}

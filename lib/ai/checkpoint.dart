import 'dart:convert';
import 'dart:io';

import 'model.dart';

class AiCheckpoint {
  static void save(AiModel model, String path) {
    File(path).createSync(recursive: true);
    File(path).writeAsStringSync(jsonEncode(model.toJson()));
  }

  static AiModel load(String path) {
    final json = jsonDecode(File(path).readAsStringSync());
    return AiModel.fromJson(json as Map<String, dynamic>);
  }
}

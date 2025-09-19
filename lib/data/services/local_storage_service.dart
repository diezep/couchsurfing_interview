import 'dart:convert';

import 'package:flutter/services.dart';

typedef JsonConverterFunction<T> = T Function(Map<String, dynamic> map);

mixin LocalStorageService<T> {
  String get path;
  JsonConverterFunction<T> get fromMapConverter;

  List<T> storage = [];

  Future<void> setup() async {
    String json = await rootBundle.loadString(path);
    List<dynamic> objects = jsonDecode(json);
    storage = objects
        .cast<Map<String, dynamic>>()
        .map<T>(fromMapConverter)
        .toList();
  }
}

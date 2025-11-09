import 'package:drift/drift.dart';
import 'dart:convert';

class StringListConverter extends TypeConverter<List<String>, String> {
  const StringListConverter();

  @override
  List<String> fromSql(String fromDb) {
    final List<dynamic> decoded = json.decode(fromDb);
    return decoded.cast<String>();
  }

  @override
  String toSql(List<String> value) {
    return json.encode(value);
  }
}
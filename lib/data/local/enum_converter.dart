import 'package:drift/drift.dart';

class EnumConverter<T extends Enum> extends TypeConverter<T, String> {
  const EnumConverter(this.values);

  final List<T> values;

  @override
  T fromSql(String fromDb) => values.byName(fromDb);

  @override
  String toSql(T value) => value.name;
}
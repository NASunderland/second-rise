import 'package:drift/drift.dart';

class EnumSetConverter<T extends Enum> extends TypeConverter<Set<T>, String> {
  const EnumSetConverter(this.values);

  final List<T> values;

  @override
  Set<T> fromSql(String fromDb) {
    if (fromDb.isEmpty) return {};
    return fromDb.split(',').map(values.byName).toSet();
  }

  @override
  String toSql(Set<T> value) => value.map((e) => e.name).join(',');
}

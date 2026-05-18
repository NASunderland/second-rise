import 'package:drift/drift.dart';

class DurationSetConverter extends TypeConverter<Set<Duration>, String> {
  const DurationSetConverter();

  @override
  Set<Duration> fromSql(String fromDb) {
    if (fromDb.isEmpty) return {};
    return fromDb.split(',').map((entry) {
      final durSplit = entry.split(':');

      final h = int.tryParse(durSplit[0]) ?? 0;
      final m = int.tryParse(durSplit[1]) ?? 0;

      return Duration(hours: h, minutes: m);
    }).toSet();
  }

  @override
  String toSql(Set<Duration> value) => value.map((entry) {
    final h = entry.inHours.remainder(60);
    final m = entry.inMinutes.remainder(60);

    return '$h:$m';
  }).join(',');
}

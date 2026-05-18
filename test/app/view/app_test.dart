import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:second_rise/app/app.dart';
import 'package:second_rise/data/data.dart';

void main() {
  group('App', () {
    testWidgets('renders without error', (tester) async {
      final db = Database(NativeDatabase.memory());
      await tester.pumpWidget(App(database: db));
      expect(find.byType(App), findsOneWidget);
      await db.close();
    });
  });
}

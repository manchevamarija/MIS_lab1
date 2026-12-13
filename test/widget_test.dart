import 'package:flutter_test/flutter_test.dart';
import 'package:exam_schedule/main.dart';

void main() {
  testWidgets('Home screen displays title', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Распоред за испити - 231286'), findsOneWidget);
  });
}
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skys_gambit/main.dart';

void main() {
  testWidgets('UI Preview menu renders cleanly', (WidgetTester tester) async {
    GoogleFonts.config.allowRuntimeFetching = false;
    await tester.pumpWidget(SkysGambitApp());
    expect(find.textContaining("Sky's Gambit"), findsWidgets);
  });
}

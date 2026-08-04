import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gaea_neo_station_desktop/presentation/neo_station_app.dart';

import 'support/test_fixture.dart';

void main() {
  testWidgets('renders the desktop contract slice and its mock disclaimer', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(1440, 1000));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final fixture = TestFixture();

    await tester.pumpWidget(
      NeoStationApp(
        coordinator: fixture.coordinator,
        fakeCloud: fixture.cloud,
        fakeLocal: fixture.local,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('GAEA AI\nNeo Station'), findsOneWidget);
    expect(find.text('Local Resources'), findsNWidgets(2));
    expect(find.textContaining('Contract Mock mode'), findsOneWidget);
    expect(find.text('Claim demo'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
  });
}

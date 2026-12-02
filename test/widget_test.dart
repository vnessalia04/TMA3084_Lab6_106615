import 'package:flutter_test/flutter_test.dart';

import 'package:hotel_booking_app/main.dart';

void main() {
  testWidgets('App opens on the Login page', (WidgetTester tester) async {
    await tester.pumpWidget(const HotelBookingApp());
    expect(find.text('Welcome Back'), findsOneWidget);
  });
}

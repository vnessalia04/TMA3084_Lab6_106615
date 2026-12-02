import 'package:material_ui/material_ui.dart';

import 'pages/dashboard_page.dart';
import 'pages/login_page.dart';
import 'pages/room_list_page.dart';
import 'pages/signup_page.dart';
import 'theme.dart';

void main() {
  runApp(const HotelBookingApp());
}

class HotelBookingApp extends StatelessWidget {
  const HotelBookingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Borneo Grand Hotel',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      // The app opens on the Login page.
      initialRoute: LoginPage.routeName,
      // Named routes = the "map" of all pages in the app.
      routes: {
        SignupPage.routeName: (context) => const SignupPage(),
        LoginPage.routeName: (context) => const LoginPage(),
        DashboardPage.routeName: (context) => const DashboardPage(),
        RoomListPage.routeName: (context) => const RoomListPage(),
      },
    );
  }
}

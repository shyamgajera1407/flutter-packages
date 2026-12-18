import 'package:material_ui/material_ui.dart';

import 'homescreen.dart';

void main() {
  runApp(const AdminApp());
}

/// Root widget for the Melos `admin_app`.
class AdminApp extends StatelessWidget {
  /// Creates an [AdminApp].
  const AdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Admin App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const HomeScreen(),
    );
  }
}

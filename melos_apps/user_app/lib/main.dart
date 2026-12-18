import 'package:material_ui/material_ui.dart';

import 'homescreen.dart';

void main() {
  runApp(const UserApp());
}

/// Root widget for the Melos `user_app`.
class UserApp extends StatelessWidget {
  /// Creates a [UserApp].
  const UserApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'User App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const HomeScreen(),
    );
  }
}

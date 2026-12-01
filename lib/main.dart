import 'package:fth/screens/home_screen.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Alışkanlık Takipçisi",
      theme: 
        ThemeData(
          colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: HomeScreen(),
    );
  }
}

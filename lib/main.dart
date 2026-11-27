import 'package:device_preview/device_preview.dart';
import 'package:hungry_app/root.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: true,
      builder: (context) => const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
     debugShowCheckedModeBanner: false,
      home:Root(),
    );
  }
}

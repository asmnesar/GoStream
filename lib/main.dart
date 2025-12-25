import 'package:flutter/material.dart';
import 'package:bitsdojo_window/bitsdojo_window.dart';
import 'package:flutter_acrylic/flutter_acrylic.dart';
import 'app/theme/app_theme.dart';
import 'features/auth/presentation/pages/login_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize window transparency
  await Window.initialize();
  await Window.setEffect(
    effect: WindowEffect.transparent,
    color: Colors.transparent,
  );

  runApp(const GoStreamApp());

  doWhenWindowReady(() {
    final win = appWindow;
    const initialSize = Size(500, 800);
    win.minSize = const Size(380, 500);
    win.size = initialSize;
    win.alignment = Alignment.center;
    win.title = "GoStream";
    win.show();
  });
}

class GoStreamApp extends StatelessWidget {
  const GoStreamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GoStream',
      theme: AppTheme.darkTheme,
      home: const LoginPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'src/screens/app_shell.dart';
import 'src/state/veggie_store.dart';
import 'src/theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(
      create: (_) => VeggieStore()..load(),
      child: const VeggieMartApp(),
    ),
  );
}

class VeggieMartApp extends StatelessWidget {
  const VeggieMartApp({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = context.select<VeggieStore, bool>((s) => s.darkMode);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'VeggieMart — Farm-to-Home Fresh Produce',
      theme: VeggieTheme.light(),
      darkTheme: VeggieTheme.dark(),
      themeMode: dark ? ThemeMode.dark : ThemeMode.light,
      home: const VeggieShell(),
    );
  }
}

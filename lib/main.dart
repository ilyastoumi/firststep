import 'package:flutter/material.dart';

import 'core/app_state.dart';
import 'core/app_theme.dart';
import 'feature/home/views/shell_page.dart';

import 'package:hive_ce_flutter/hive_flutter.dart';

import 'core/mock_data.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await initDb();
  runApp(const FirstStepApp());
}

class FirstStepApp extends StatelessWidget {
  const FirstStepApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([themeMode, isArabic]),
      builder: (_, _) => MaterialApp(
        title: 'FirstStep',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: themeMode.value,
        builder: (c, child) => Directionality(
          textDirection: isArabic.value ? TextDirection.rtl : TextDirection.ltr,
          child: child!,
        ),
        home: const ShellPage(),
      ),
    );
  }
}

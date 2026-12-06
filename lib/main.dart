import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:states/core/theme/app_theme.dart';
import 'package:states/features/cubit/simple_bloc_observer.dart';
import 'package:states/home/home_page.dart';

void main() {
  // Trace every Cubit emit in the console, only while developing.
  if (kDebugMode) Bloc.observer = SimpleBlocObserver();
  // The OFL requires the license to travel with the bundled Allo font.
  LicenseRegistry.addLicense(() async* {
    final license = await rootBundle.loadString('assets/fonts/allo/OFL.txt');
    yield LicenseEntryWithLineBreaks(['Allo font'], license);
  });
  runApp(const ProviderScope(child: StatesApp()));
}

class StatesApp extends StatelessWidget {
  const StatesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter State Management Playground',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      home: const HomePage(),
    );
  }
}

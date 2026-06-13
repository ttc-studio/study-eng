import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'core/router.dart';
import 'core/theme.dart';
import 'data/models/app_settings_model.dart';
import 'data/models/study_session_model.dart';
import 'data/models/word_progress_model.dart';
import 'data/repositories/progress_repository.dart';
import 'data/repositories/session_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(WordProgressModelAdapter());
  Hive.registerAdapter(StudySessionModelAdapter());
  Hive.registerAdapter(AppSettingsModelAdapter());
  await ProgressRepository.openBox();
  await SessionRepository.openBox();
  await Hive.openBox<AppSettingsModel>('app_settings');

  await MobileAds.instance.initialize();

  runApp(const ProviderScope(child: VocabApp()));
}

class VocabApp extends StatelessWidget {
  const VocabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: '초등 영단어 800',
      theme: AppTheme.dark,
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
    );
  }
}

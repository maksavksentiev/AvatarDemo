import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:avatar_demo/getx/pages/avatar_page_getx.dart';
import 'package:avatar_demo/provider/pages/avatar_page_provider.dart';
import 'package:avatar_demo/provider/avatar_provider.dart';
import 'package:avatar_demo/bloc/pages/avatar_page_bloc.dart';
import 'package:avatar_demo/bloc/avatar_bloc.dart';
import 'package:avatar_demo/bloc/avatar_event.dart';
import 'package:avatar_demo/core/theme/design_system.dart';
import 'package:avatar_demo/core/di/service_locator.dart';
import 'package:avatar_demo/l10n/app_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize dependency injection
  await setupServiceLocator();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Avatar Demo',
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en', ''),
      ],
      theme: AppTheme.light,
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.homeTitle, style: AppTypography.homeButton),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Get.to(() => const AvatarPageGetX());
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxxxl, vertical: AppSpacing.xl),
              ),
              child: Text(l10n.getxImplementation, style: AppTypography.homeButton),
            ),
            const SizedBox(height: AppSpacing.xl),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ChangeNotifierProvider(
                      create: (_) => AvatarProvider(),
                      child: const AvatarPageProvider(),
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxxxl, vertical: AppSpacing.xl),
              ),
              child: Text(l10n.providerImplementation, style: AppTypography.homeButton),
            ),
            const SizedBox(height: AppSpacing.xl),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => BlocProvider(
                      create: (context) => getIt<AvatarBloc>()..add(const LoadAvatars()),
                      child: const AvatarPageBloc(),
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxxxl, vertical: AppSpacing.xl),
              ),
              child: Text(l10n.blocImplementation, style: AppTypography.homeButton),
            ),
          ],
        ),
      ),
    );
  }
}

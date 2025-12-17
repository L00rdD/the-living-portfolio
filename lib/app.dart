import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'presentation/bloc/example/example_bloc.dart';
import 'presentation/pages/themes/theme_preview_page.dart';
import 'presentation/themes/futuristic_dark/theme.dart';
import 'presentation/themes/theme_effects.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Clean Template',
      theme: futuristicDarkTheme(),
      builder: (context, child) {
        final effects = Theme.of(context).extension<ThemeEffects>();

        if (effects == null) {
          return child ?? const SizedBox.shrink();
        }

        return Container(
          decoration: BoxDecoration(
            gradient: effects.backgroundGradient,
          ),
          child: child,
        );
      },
      home: BlocProvider(
        create: (_) => ExampleBloc()..add(const ExampleEvent.started()),
        child: const ThemePreviewPage(),
      ),
    );
  }
}

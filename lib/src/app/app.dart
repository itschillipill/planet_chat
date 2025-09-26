import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:planet_chat/src/app/pages/home_page.dart';
import 'package:planet_chat/src/utils/app_data.dart';
import 'package:planet_chat/src/utils/theme/theme.dart';

import 'dependencies/widgets/dependencies_scope.dart';
import 'widgets/windows_scope.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final dependencies = DependenciesScope.of(context);
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => dependencies.authCubit),
        BlocProvider(create: (context) => dependencies.chatCubit),
      ],
      child: MaterialApp(
        title: AppData.appName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        home: const MyHomePage(),
        builder:
            (context, child) => MediaQuery(
              data: MediaQuery.of(context).copyWith(textScaleFactor: 1),
              child: WindowScope(
                title: AppData.appName,
                child: child ?? const SizedBox.shrink(),
              ),
            ),
      ),
    );
  }
}

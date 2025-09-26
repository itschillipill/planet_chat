import 'dart:async';

import 'package:planet_chat/src/app/dependencies/platform/initialization_vm.dart'
    // ignore: uri_does_not_exist
    if (dart.library.html) 'package:planet_chat/src/app/dependencies/platform/initialization_js.dart';
import 'package:meta/meta.dart';
import 'package:planet_chat/src/auth/cubit/auth_cubit.dart';
import 'package:planet_chat/src/chat/cubit/chat_cubit.dart';
import 'package:planet_chat/src/utils/storage/shared_preferences.dart';
import 'package:planet_chat/src/utils/storage/storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dependencies.dart';

typedef _InitializationStep =
    FutureOr<void> Function(MutableDependencies dependencies);

class MutableDependencies implements Dependencies {
  @override
  late final Storage storage;
  @override
  late final AuthCubit authCubit;
  @override
  late final ChatCubit chatCubit;
}

@internal
mixin InitializeDependencies {
  @protected
  Future<Dependencies> $initializeDependencies({
    void Function(int progress, String message)? onProgress,
  }) async {
    final steps = _initializationSteps;
    final dependencies = MutableDependencies();
    final totalSteps = steps.length;
    for (var currentStep = 0; currentStep < totalSteps; currentStep++) {
      final step = steps[currentStep];
      final percent = (currentStep * 100 ~/ totalSteps).clamp(0, 100);
      onProgress?.call(percent, step.$1);
      print(
        'Initialization | $currentStep/$totalSteps ($percent%) | "${step.$1}"',
      );
      await step.$2(dependencies);
    }
    return dependencies;
  }

  List<(String, _InitializationStep)> get _initializationSteps =>
      <(String, _InitializationStep)>[
        // 1. Инициализация платформы
        ('Platform pre-initialization', (_) => $platformInitialization()),

        // 2. SharedPreferences
        (
          'SharedPreferences initialization',
          (deps) async {
            await Future.delayed(const Duration(seconds: 1));
            final sp = await SharedPreferences.getInstance();
            deps.storage = SharedPreferencesStorage(sp);
          },
        ),

        // 3. AuthCubit
        (
          'AuthCubit initialization',
          (deps) async {
            await Future.delayed(const Duration(seconds: 1));
            deps.authCubit = AuthCubit(storage: deps.storage);
          },
        ),

        // 4. ChatCubit
        (
          'ChatCubit initialization',
          (deps) async {
            await Future.delayed(const Duration(seconds: 1));
            deps.chatCubit = ChatCubit(storage: deps.storage);
          },
        ),
      ];
}

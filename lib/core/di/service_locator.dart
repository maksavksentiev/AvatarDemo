import 'package:get_it/get_it.dart';
import 'package:avatar_demo/data/avatar_repository.dart';
import 'package:avatar_demo/data/avatar_repository_interface.dart';
import 'package:avatar_demo/utils/logger.dart';
import 'package:avatar_demo/bloc/avatar_bloc.dart';

final getIt = GetIt.instance;

/// Initialize dependency injection container
Future<void> setupServiceLocator() async {
  // Register logger
  getIt.registerLazySingleton<AppLogger>(() => AppLogger());

  // Register repositories
  getIt.registerLazySingleton<IAvatarRepository>(
    () => AvatarRepository(),
  );

  // Register Bloc as factory (new instance each time)
  getIt.registerFactory<AvatarBloc>(
    () => AvatarBloc(
      repository: getIt<IAvatarRepository>(),
      logger: getIt<AppLogger>(),
    ),
  );
}

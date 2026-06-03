import 'package:get_it/get_it.dart';

import '../../app/localization/locale_cubit.dart';
import '../../app/theme/theme_cubit.dart';
import '../../features/todos/data/datasources/todo_local_data_source.dart';
import '../../features/todos/data/repositories/todo_repository_impl.dart';
import '../../features/todos/domain/repositories/todo_repository.dart';
import '../../features/todos/presentation/bloc/todo_bloc.dart';
import '../storage/encrypted_hive_storage.dart';

final GetIt sl = GetIt.instance;

void configureDependencies() {
  if (!sl.isRegistered<EncryptedHiveStorage>()) {
    sl.registerLazySingleton<EncryptedHiveStorage>(EncryptedHiveStorage.new);
  }

  if (!sl.isRegistered<TodoLocalDataSource>()) {
    sl.registerLazySingleton<TodoLocalDataSource>(
      () => HiveTodoLocalDataSource(sl<EncryptedHiveStorage>()),
    );
  }

  if (!sl.isRegistered<TodoRepository>()) {
    sl.registerLazySingleton<TodoRepository>(
      () => TodoRepositoryImpl(sl<TodoLocalDataSource>()),
    );
  }

  if (!sl.isRegistered<TodoBloc>()) {
    sl.registerFactory<TodoBloc>(() => TodoBloc(sl<TodoRepository>()));
  }

  if (!sl.isRegistered<LocaleCubit>()) {
    sl.registerFactory<LocaleCubit>(
      () => LocaleCubit(sl<EncryptedHiveStorage>()),
    );
  }

  if (!sl.isRegistered<ThemeCubit>()) {
    sl.registerFactory<ThemeCubit>(
      () => ThemeCubit(sl<EncryptedHiveStorage>()),
    );
  }
}

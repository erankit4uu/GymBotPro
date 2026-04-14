import 'package:get_it/get_it.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gym_bot/features/history/data/datasources/history_remote_datasource.dart';
import 'package:gym_bot/features/history/data/domain/repository/history_repository_impl.dart';
import 'package:gym_bot/features/history/data/domain/usecase/history_usecase.dart';
import 'package:gym_bot/features/history/presentation/bloc/history_bloc.dart';

import '../../features/auth/data/datasource/auth_repository_datasource.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/usecases/login_usecase.dart';
import '../../features/auth/domain/usecases/register_usecase.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/home/data/datasources/workout_remote_datasource.dart';
import '../../features/home/domain/repositories/workout_repository.dart';
import '../../features/home/domain/repositories/workout_repository_impl.dart';
import '../../features/home/domain/usecase/workout_usecase.dart';
import '../../features/home/presentation/bloc/workout_bloc.dart';


final sl = GetIt.instance;

Future<void> init() async {
  //! Features - Auth
  sl.registerFactory(() => AuthBloc(loginUseCase: sl(), registerUseCase: sl()));
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => RegisterUseCase(sl()));
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(remoteDataSource: sl()));
  sl.registerLazySingleton<AuthRemoteDataSource>(() => AuthRemoteDataSourceImpl(firebaseAuth: sl(), firestore: sl()));

  //! Features - Workout
  sl.registerFactory(() => WorkoutBloc(getWorkouts: sl()));
  sl.registerLazySingleton(() => GetWorkoutsUseCase(sl()));
  sl.registerLazySingleton<WorkoutRepository>(() => WorkoutRepositoryImpl(remoteDataSource: sl()));
  sl.registerLazySingleton<WorkoutRemoteDataSource>(() => WorkoutRemoteDataSourceImpl(firestore: sl()));

  //! External
  sl.registerLazySingleton(() => FirebaseAuth.instance);
  sl.registerLazySingleton(() => FirebaseFirestore.instance);

//   History
  sl.registerFactory(() => HistoryBloc(getHistory: sl(), saveWorkoutToHistory: sl()));
  sl.registerLazySingleton(() => GetHistoryUseCase(sl()));
  sl.registerLazySingleton(() => SaveWorkoutToHistoryUseCase(sl()));
  sl.registerLazySingleton<HistoryRepository>(() => HistoryRepositoryImpl(remoteDataSource: sl()));
  sl.registerLazySingleton<HistoryRemoteDataSource>(() => HistoryRemoteDataSourceImpl(firestore: sl()));
  }

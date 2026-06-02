import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fire_chat_app/features/Auth/data/datasources/auth_remote_data_sourse.dart';

import 'package:fire_chat_app/features/Auth/data/repositories/auth_repository_imp.dart';
import 'package:fire_chat_app/features/Auth/domain/repositories/auth_repository.dart';
import 'package:fire_chat_app/features/Auth/domain/usecases/login_usecase.dart';
import 'package:fire_chat_app/features/Auth/domain/usecases/signup_usecase.dart';
import 'package:fire_chat_app/features/Auth/presentation/cubit/auth_cubit.dart';
import 'package:fire_chat_app/features/message/data/data_source/message_remote_data_source.dart';
import 'package:fire_chat_app/features/message/data/repositories/message_repository_impl.dart';
import 'package:fire_chat_app/features/message/domain/repositories/message_repository.dart';
import 'package:fire_chat_app/features/message/domain/usecases/get_message_use_case.dart';
import 'package:fire_chat_app/features/message/domain/usecases/send_message_use_case.dart';
import 'package:fire_chat_app/features/message/presentation/cubit/message_cubit.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

Future<void> init() async {
  sl.registerLazySingleton(() => FirebaseAuth.instance);
  sl.registerLazySingleton(() => FirebaseFirestore.instance);

  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(),
  );

  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));

  sl.registerLazySingleton(() => LoginUseCase(sl()));

  sl.registerFactory(() => LoginCubit(sl()));
  sl.registerLazySingleton(() => SignUpUseCase(sl()));

  sl.registerFactory(() => SignUpCubit(sl()));
  sl.registerLazySingleton<MessageRemoteDataSource>(
    () => MessageRemoteDataSourceImpl(sl()),
  );

  sl.registerLazySingleton<MessageRepository>(
    () => MessageRepositoryImpl(sl()),
  );

  sl.registerLazySingleton(() => GetMessagesUseCase(sl()));

  sl.registerLazySingleton(() => SendMessageUseCase(sl()));

  sl.registerFactory(
    () => MessageCubit(getMessagesUseCase: sl(), sendMessageUseCase: sl()),
  );
}

//

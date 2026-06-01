import 'package:cure_app/core/di/injection_container.dart';
import 'package:cure_app/features/chat/data/datasources/chate_remot_datasources.dart';
import 'package:cure_app/features/chat/data/realtime/signalr_service.dart';
import 'package:cure_app/features/chat/data/repositories/chat_repository_impl.dart';
import 'package:cure_app/features/chat/domain/repositories/chat_repository.dart';
import 'package:cure_app/features/chat/domain/usecases/connect_usecase.dart';
import 'package:cure_app/features/chat/domain/usecases/disconnect_usecase.dart';
import 'package:cure_app/features/chat/domain/usecases/get_chats_unread_usecase.dart';
import 'package:cure_app/features/chat/domain/usecases/get_chats_usecase.dart';
import 'package:cure_app/features/chat/domain/usecases/mark_chat_as_favourite_usecase.dart';
import 'package:cure_app/features/chat/domain/usecases/on_message_usecase.dart';
import 'package:cure_app/features/chat/domain/usecases/send_message_usercase.dart';
import 'package:cure_app/features/chat/domain/usecases/start_message_usecase.dart';
import 'package:cure_app/features/chat/presentation/cubit/chat_cubit.dart';

void setupChatLocator() {
  sl.registerLazySingleton(() => SignalRService());

  sl.registerLazySingleton<ChatRepository>(
    () => ChatRepositoryImpl(
      remote: ChatRemoteDataSourceImpl(sl()),
      signalR: SignalRService(),
    ),
  );

  sl.registerLazySingleton<ChatRemoteDataSource>(
    () => ChatRemoteDataSourceImpl(sl()),
  );

  sl.registerLazySingleton(() => ConnectUsecase(sl()));
  sl.registerLazySingleton(() => GetChatsUsecase(sl()));
  sl.registerLazySingleton(() => SendMessageUsercase(sl()));
  sl.registerLazySingleton(() => OnMessageUsecase(sl()));
  sl.registerLazySingleton(() => DisconnectUsecase(sl()));
  sl.registerLazySingleton(() => StartMessageUsecase(sl()));
  sl.registerLazySingleton(() => GetChatsUnreadUsecase(sl()));
  sl.registerLazySingleton(() => MarkChatAsFavouriteUsecase(sl()));

  sl.registerFactory(
    () => ChatCubit(sl(), sl(), sl(), sl(), sl(), sl(), sl(), sl()),
  );
}

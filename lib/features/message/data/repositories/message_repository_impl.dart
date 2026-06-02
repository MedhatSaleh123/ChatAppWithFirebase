import 'package:dartz/dartz.dart';
import 'package:fire_chat_app/core/errors/failure.dart';
import 'package:fire_chat_app/features/message/data/data_source/message_remote_data_source.dart';
import 'package:fire_chat_app/features/message/domain/entities/message_entity.dart';
import 'package:fire_chat_app/features/message/domain/repositories/message_repository.dart';

class MessageRepositoryImpl implements MessageRepository {
  final MessageRemoteDataSource remote;

  MessageRepositoryImpl(this.remote);

  @override
  Stream<Either<Failure, List<MessageEntity>>> getMessages(String chatId) {
    return remote.getMessages(chatId).map((messages) => Right(messages));
  }

  @override
  Future<Either<Failure, Unit>> sendMessage({
    required String chatId,
    required String text,
    required String senderId,
  }) async {
    try {
      await remote.sendMessage(chatId: chatId, text: text, senderId: senderId);

      return right(unit);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}

import 'package:dartz/dartz.dart';
import 'package:fire_chat_app/core/errors/failure.dart';
import 'package:fire_chat_app/features/message/domain/entities/message_entity.dart';

abstract class MessageRepository {
  Stream<Either<Failure, List<MessageEntity>>> getMessages(String chatId);

  Future<Either<Failure, Unit>> sendMessage({
    required String chatId,
    required String text,
    required String senderId,
  });
}

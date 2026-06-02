import 'package:dartz/dartz.dart';
import 'package:fire_chat_app/core/errors/failure.dart';
import 'package:fire_chat_app/features/message/domain/entities/message_entity.dart';
import 'package:fire_chat_app/features/message/domain/repositories/message_repository.dart';

class GetMessagesUseCase {
  final MessageRepository repository;

  GetMessagesUseCase(this.repository);

  Stream<Either<Failure, List<MessageEntity>>> call(String chatId) {
    return repository.getMessages(chatId);
  }
}

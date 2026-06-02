import 'package:dartz/dartz.dart';
import 'package:fire_chat_app/core/errors/failure.dart';
import 'package:fire_chat_app/features/message/domain/repositories/message_repository.dart';

class SendMessageUseCase {
  final MessageRepository repository;

  SendMessageUseCase(this.repository);

  Future<Either<Failure, Unit>> call({
    required String chatId,
    required String text,
    required String senderId,
  }) {
    return repository.sendMessage(
      chatId: chatId,
      text: text,
      senderId: senderId,
    );
  }
}

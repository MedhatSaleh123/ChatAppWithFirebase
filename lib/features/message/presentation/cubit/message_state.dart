import 'package:fire_chat_app/features/message/domain/entities/message_entity.dart';

sealed class MessageState {}

final class MessageInitial extends MessageState {}

final class MessageLoading extends MessageState {}

final class MessageLoaded extends MessageState {
  final List<MessageEntity> messages;

  MessageLoaded(this.messages);
}

final class MessageFailure extends MessageState {
  final String message;

  MessageFailure(this.message);
}

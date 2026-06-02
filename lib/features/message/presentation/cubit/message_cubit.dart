import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fire_chat_app/features/message/data/models/message_model.dart';
import 'package:fire_chat_app/features/message/domain/usecases/get_message_use_case.dart';
import 'package:fire_chat_app/features/message/domain/usecases/send_message_use_case.dart';
import 'package:fire_chat_app/features/message/presentation/cubit/message_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MessageCubit extends Cubit<MessageState> {
  final GetMessagesUseCase getMessagesUseCase;

  final SendMessageUseCase sendMessageUseCase;

  StreamSubscription? _subscription;

  MessageCubit({
    required this.getMessagesUseCase,
    required this.sendMessageUseCase,
  }) : super(MessageInitial());
  StreamSubscription? _messagesSubscription;

  void streamMessages(String chatId) {
    emit(MessageLoading());

    _messagesSubscription?.cancel();

    _messagesSubscription = FirebaseFirestore.instance
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .listen(
          (snapshot) {
            final messages = snapshot.docs
                .map((e) => MessageModel.fromJson(e.data()))
                .toList();

            emit(MessageLoaded(messages));
          },
          onError: (e) {
            emit(MessageFailure(e.toString()));
          },
        );
  }

  Future<void> loadMessages(String chatId) async {
    emit(MessageLoading());

    await _subscription?.cancel();

    _subscription = getMessagesUseCase(chatId).listen((result) {
      result.fold(
        (failure) {
          emit(MessageFailure(failure.message));
        },
        (messages) {
          emit(MessageLoaded(messages));
        },
      );
    });
  }

  Future<void> sendMessage({
    required String chatId,
    required String text,
    required String senderId,
  }) async {
    final result = await sendMessageUseCase(
      chatId: chatId,
      text: text,
      senderId: senderId,
    );

    result.fold((failure) {
      emit(MessageFailure(failure.message));
    }, (_) {});
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}

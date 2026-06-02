import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fire_chat_app/features/message/data/models/message_model.dart';

abstract class MessageRemoteDataSource {
  Stream<List<MessageModel>> getMessages(String chatId);

  Future<void> sendMessage({
    required String chatId,
    required String text,
    required String senderId,
  });
}

class MessageRemoteDataSourceImpl implements MessageRemoteDataSource {
  final FirebaseFirestore firestore;

  MessageRemoteDataSourceImpl(this.firestore);

  @override
  Stream<List<MessageModel>> getMessages(String chatId) {
    return firestore
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((e) => MessageModel.fromJson(e.data()))
              .toList(),
        );
  }

  @override
  Future<void> sendMessage({
    required String chatId,
    required String text,
    required String senderId,
  }) async {
    final doc = firestore
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .doc();

    await doc.set({
      'id': doc.id,
      'senderId': senderId,
      'text': text,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}

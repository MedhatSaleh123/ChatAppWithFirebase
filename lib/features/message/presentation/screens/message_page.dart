import 'package:fire_chat_app/features/message/presentation/cubit/message_cubit.dart';
import 'package:fire_chat_app/features/message/presentation/cubit/message_state.dart';
import 'package:fire_chat_app/features/message/presentation/widgets/chat_bubble.dart';
import 'package:fire_chat_app/features/message/presentation/widgets/message_page_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MessagePage extends StatefulWidget {
  const MessagePage({
    super.key,
    required this.chatId,
    required this.currentUserId,
    required this.image,
    required this.name,
  });
  final String chatId;
  final String currentUserId;
  final String image;
  final String name;
  @override
  State<MessagePage> createState() => _MessagePageState();
}

class _MessagePageState extends State<MessagePage> {
  @override
  void initState() {
    super.initState();

    context.read<MessageCubit>().streamMessages(widget.chatId);
  }

  final controller = TextEditingController();
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ================= TOP BAR =================
      appBar: MessagePageAppBar(image: widget.image, name: widget.name),

      // ================= BODY =================
      body: Column(
        children: [
          // DAY HEADER
          Container(
            padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
            decoration: BoxDecoration(
              color: const Color(0xffF2F7FB),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Text(
              "Today",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          // MESSAGES
          Expanded(
            child: BlocBuilder<MessageCubit, MessageState>(
              builder: (context, state) {
                if (state is MessageLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is MessageFailure) {
                  return Center(child: Text(state.message));
                }

                if (state is MessageLoaded) {
                  return ListView.builder(
                    reverse: true,
                    itemCount: state.messages.length,
                    itemBuilder: (_, index) {
                      final message = state.messages[index];

                      return MessageBubble(
                        text: message.text,
                        time: '10:55',
                        isMe: message.senderId == widget.currentUserId,
                      );
                    },
                  );
                }

                return const SizedBox();
              },
            ),
          ),

          ///////////////////////////////////////////////////////////
          // Expanded(
          //   child: ListView.builder(
          //     itemCount: 20,
          //     itemBuilder: (context, index) {
          //       return MessageBubble(
          //         text: "Hello medhat",
          //         time: "10:23 Am",
          //         isMe: index % 2 == 0 ? false : true,
          //       );
          //     },
          //   ),
          // ),
          /////////////////////////////////////////////////////////////////////////
          // INPUT BAR
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                // Expanded(child: TextField(controller: controller)),
                Expanded(
                  child: TextFormField(
                    controller: controller,
                    style: const TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      hintText: "Type a message...",
                      hintStyle: const TextStyle(color: Colors.black),
                      filled: true,
                      fillColor: const Color(0xFFF3F6F6),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    if (controller.text.isNotEmpty) {
                      context.read<MessageCubit>().sendMessage(
                        chatId: widget.chatId,
                        text: controller.text.trim(),
                        senderId: widget.currentUserId,
                      );

                      controller.clear();
                    }
                  },
                  icon: const Icon(Icons.send),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

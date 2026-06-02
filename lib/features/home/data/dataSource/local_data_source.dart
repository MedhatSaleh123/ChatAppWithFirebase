import 'package:fire_chat_app/features/home/data/models/chat_user.dart';
import 'package:fire_chat_app/features/home/data/models/navigation_item.dart';
import 'package:fire_chat_app/features/home/data/models/story.dart';

final List<Story> stories = [
  Story(name: "My status", image: "assets/all/Ellipse 308.png", seen: false),
  Story(name: "Sophia", image: "assets/all/Rectangle 1092 (1).png", seen: true),
  Story(
    name: "Daniel",
    image: "assets/all/Rectangle 1092 (2).png",
    seen: false,
  ),
  Story(name: "Emma", image: "assets/all/Rectangle 1092 (3).png", seen: true),
  Story(name: "Alex", image: "assets/all/Rectangle 1092 (4).png", seen: false),
  Story(name: "Sophia", image: "assets/all/Rectangle 1092 (5).png", seen: true),
  Story(
    name: "Daniel",
    image: "assets/all/Rectangle 1092 (6).png",
    seen: false,
  ),
  Story(name: "Emma", image: "assets/all/Rectangle 1092 (3).png", seen: true),
];
final List<ChatUser> users = [
  ChatUser(
    name: "Sophia",
    message: "Let's meet tomorrow 🔥",
    time: "09:24",
    image: "assets/all/Rectangle 1092 (1).png",
    isOnline: true,
  ),
  ChatUser(
    name: "Daniel",
    message: "I sent the files",
    time: "08:10",
    image: "assets/all/Rectangle 1092 (2).png",
  ),
  ChatUser(
    name: "Emma",
    message: "Typing...",
    time: "Yesterday",
    image: "assets/all/Rectangle 1092 (4).png",

    isOnline: true,
  ),
  ChatUser(
    name: "Alex",
    message: "See you soon ❤️",
    time: "Mon",
    image: "assets/all/Rectangle 1092 (5).png",
  ),
  ChatUser(
    name: "Olivia",
    message: "Where are you?",
    time: "Sun",
    image: "assets/all/Rectangle 1092 (2).png",
  ),
];

final List<NavigationItem> items = [
  NavigationItem(icon: "assets/all/Message.png", label: "Message"),
  NavigationItem(icon: "assets/all/Call.png", label: "Calls"),
  NavigationItem(icon: "assets/all/user.png", label: "Contacts"),
  NavigationItem(icon: "assets/all/settings.png", label: "Settings"),
];

import 'package:flutter/material.dart';

const rooms = ['Pecinta Musik', 'Gamer Indonesia', 'Cari Teman', 'Andi', 'Rina'];

void openRoom(BuildContext context, String title) {
  if (!rooms.contains(title)) return;
  Navigator.push(context, MaterialPageRoute(builder: (_) => ChatRoom(title)));
}

class ChatRoom extends StatefulWidget {
  final String title;
  const ChatRoom(this.title, {super.key});
  @override
  State<ChatRoom> createState() => _ChatRoomState();
}

class _ChatRoomState extends State<ChatRoom> {
  final input = TextEditingController();
  final messages = <(String, bool)>[('Halo! Selamat datang 👋', false)];
  final replies = ['Wah, seru tuh!', 'Terus gimana?', 'Haha, setuju 😄', 'Mau main game bareng?'];
  int next = 0;

  void send() {
    final text = input.text.trim();
    if (text.isEmpty) return;
    input.clear();
    setState(() => messages.add((text, true)));
    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted) return;
      setState(() => messages.add((replies[next++ % replies.length], false)));
    });
  }

  @override
  void dispose() {
    input.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(widget.title)),
    body: SafeArea(child: Column(children: [
      Expanded(child: ListView(
        reverse: true,
        padding: const EdgeInsets.all(16),
        children: [
          for (final (text, mine) in messages.reversed)
            Align(
              alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
              child: Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: mine ? const Color(0xFF542A91) : const Color(0xFF19152B),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(text),
              ),
            ),
        ],
      )),
      Padding(
        padding: const EdgeInsets.all(12),
        child: Row(children: [
          Expanded(child: TextField(
            controller: input,
            onSubmitted: (_) => send(),
            decoration: const InputDecoration(hintText: 'Tulis pesan...'),
          )),
          IconButton(onPressed: send, icon: const Icon(Icons.send)),
        ]),
      ),
    ])),
  );
}

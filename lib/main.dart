import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'chat_room.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const ChatVerseApp());
}
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const ChatVerseApp());
}
const bg = Color(0xFF0B0A16);
const panel = Color(0xFF19152B);
const purple = Color(0xFF9B5CFF);
const blue = Color(0xFF35B8FF);

class ChatVerseApp extends StatelessWidget {
  const ChatVerseApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'CHATVERSE',
    theme: ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: bg,
      colorScheme: ColorScheme.fromSeed(seedColor: purple, brightness: Brightness.dark, surface: panel),
      useMaterial3: true,
    ),
    home: const MainShell(),
  );
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int index = 0;
  final pages = const [HomePage(), ChatPage(), GamesPage(), WalletPage(), ProfilePage()];
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: pages[index]),
    bottomNavigationBar: NavigationBar(
      backgroundColor: panel,
      indicatorColor: purple.withOpacity(.22),
      selectedIndex: index,
      onDestinationSelected: (v) => setState(() => index = v),
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
        NavigationDestination(icon: Icon(Icons.chat_bubble_outline), label: 'Chat'),
        NavigationDestination(icon: Icon(Icons.sports_esports_outlined), label: 'Game'),
        NavigationDestination(icon: Icon(Icons.diamond_outlined), label: 'Wallet'),
        NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profil'),
      ],
    ),
  );
}

class PageFrame extends StatelessWidget {
  final String title, subtitle;
  final Widget child;
  const PageFrame({super.key, required this.title, required this.subtitle, required this.child});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(20),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(fontSize: 27, fontWeight: FontWeight.w800)),
      const SizedBox(height: 5),
      Text(subtitle, style: TextStyle(color: Colors.white.withOpacity(.62))),
      const SizedBox(height: 22),
      Expanded(child: child),
    ]),
  );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) => PageFrame(title: 'CHATVERSE ✨', subtitle: 'Temukan teman, ngobrol, dan bermain bersama.', child: ListView(children: [
    Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(borderRadius: BorderRadius.circular(22), gradient: const LinearGradient(colors: [Color(0xFF542A91), Color(0xFF174C83)])), child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('SELAMAT DATANG, PLAYER!', style: TextStyle(fontWeight: FontWeight.bold)),
      SizedBox(height: 8),
      Text('Dunia obrolan dan permainan ada di sini.', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w700)),
      SizedBox(height: 12),
      Text('Level 1  •  100 XP', style: TextStyle(color: Colors.white70)),
    ])),
    const SizedBox(height: 22), const SectionTitle('Teman online'), const SizedBox(height: 12),
    const Row(children: [OnlineAvatar(label: 'A'), SizedBox(width: 14), OnlineAvatar(label: 'R'), SizedBox(width: 14), OnlineAvatar(label: 'D'), SizedBox(width: 14), OnlineAvatar(label: 'M')]),
    const SizedBox(height: 22), const SectionTitle('Room populer'), const SizedBox(height: 10),
    const InfoTile(icon: Icons.music_note, title: 'Pecinta Musik', detail: '128 anggota online'),
    const InfoTile(icon: Icons.sports_esports, title: 'Gamer Indonesia', detail: '86 anggota online'),
    const InfoTile(icon: Icons.people_alt, title: 'Cari Teman', detail: '54 anggota online'),
  ]));
}

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});
  @override
  Widget build(BuildContext context) => PageFrame(title: 'Obrolan', subtitle: 'Percakapan dan teman kamu.', child: ListView(children: const [
    InfoTile(icon: Icons.account_circle, title: 'Andi', detail: 'Halo! Apa kabar?', trailing: '09:41'),
    InfoTile(icon: Icons.account_circle, title: 'Rina', detail: 'Ayo main quiz!', trailing: 'Kemarin'),
    InfoTile(icon: Icons.groups, title: 'Gamer Indonesia', detail: 'Budi: gas mabar malam ini', trailing: '12'),
    InfoTile(icon: Icons.groups, title: 'Pecinta Musik', detail: 'Ada rekomendasi lagu baru?', trailing: '3'),
  ]));
}

class GamesPage extends StatelessWidget {
  const GamesPage({super.key});
  @override
  Widget build(BuildContext context) => PageFrame(title: 'Game Center 🎮', subtitle: 'Pilih permainan dan tantang teman.', child: ListView(children: const [
    InfoTile(icon: Icons.quiz, title: 'Quiz Battle', detail: 'Adu pengetahuan bersama teman'),
    InfoTile(icon: Icons.grid_3x3, title: 'Tic Tac Toe', detail: 'Permainan strategi klasik'),
    InfoTile(icon: Icons.text_fields, title: 'Tebak Kata', detail: 'Uji kemampuan kosakata'),
    InfoTile(icon: Icons.back_hand, title: 'Suit Online', detail: 'Batu, gunting, kertas'),
  ]));
}

class WalletPage extends StatelessWidget {
  const WalletPage({super.key});
  @override
  Widget build(BuildContext context) => PageFrame(title: 'Wallet', subtitle: 'Aset virtual dan hadiah kamu.', child: Column(children: const [
    Row(children: [Expanded(child: BalanceCard(icon: Icons.monetization_on, label: 'Gold Coin', value: '100')), SizedBox(width: 12), Expanded(child: BalanceCard(icon: Icons.diamond, label: 'Diamond', value: '0'))]),
    SizedBox(height: 20),
    InfoTile(icon: Icons.card_giftcard, title: 'Toko hadiah', detail: 'Stiker, avatar, dan item virtual'),
    InfoTile(icon: Icons.receipt_long, title: 'Riwayat transaksi', detail: 'Belum ada transaksi'),
    InfoTile(icon: Icons.event, title: 'Bonus harian', detail: 'Hadiah login setiap hari'),
  ]));
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) => PageFrame(title: 'Profil', subtitle: 'Kelola identitas CHATVERSE kamu.', child: Column(children: const [
    CircleAvatar(radius: 42, backgroundColor: purple, child: Icon(Icons.person, size: 48)),
    SizedBox(height: 12),
    Text('Player Baru', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
    Text('@player_baru', style: TextStyle(color: Colors.white60)),
    SizedBox(height: 24),
    InfoTile(icon: Icons.edit, title: 'Edit profil', detail: 'Nama, foto, dan bio'),
    InfoTile(icon: Icons.shield, title: 'Privasi & keamanan', detail: 'Blokir dan laporan'),
    InfoTile(icon: Icons.settings, title: 'Pengaturan', detail: 'Notifikasi dan preferensi'),
    InfoTile(icon: Icons.help_outline, title: 'Pusat bantuan', detail: 'Bantuan CHATVERSE'),
  ]));
}

class SectionTitle extends StatelessWidget {
  final String text;
  const SectionTitle(this.text, {super.key});
  @override
  Widget build(BuildContext context) => Text(text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold));
}
class OnlineAvatar extends StatelessWidget {
  final String label;
  const OnlineAvatar({super.key, required this.label});
  @override
  Widget build(BuildContext context) => Stack(children: [
    CircleAvatar(radius: 25, backgroundColor: purple.withOpacity(.3), child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold))),
    Positioned(right: 0, bottom: 0, child: Container(width: 12, height: 12, decoration: BoxDecoration(color: Colors.greenAccent, shape: BoxShape.circle, border: Border.all(color: bg, width: 2)))),
  ]);
}
class InfoTile extends StatelessWidget {
  final IconData icon;
  final String title, detail;
  final String? trailing;
  const InfoTile({super.key, required this.icon, required this.title, required this.detail, this.trailing});
  @override
  Widget build(BuildContext context) => Card(color: panel, margin: const EdgeInsets.only(bottom: 10), child: ListTile(
        onTap: () => openRoom(context, title),
    leading: CircleAvatar(backgroundColor: purple.withOpacity(.2), child: Icon(icon, color: blue)),
    title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
    subtitle: Text(detail, maxLines: 1, overflow: TextOverflow.ellipsis),
    trailing: trailing == null ? const Icon(Icons.chevron_right) : Text(trailing!, style: const TextStyle(color: Colors.white54)),
  ));
}
class BalanceCard extends StatelessWidget {
  final IconData icon;
  final String label, value;
  const BalanceCard({super.key, required this.icon, required this.label, required this.value});
  @override
  Widget build(BuildContext context) => Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(18), border: Border.all(color: purple.withOpacity(.35))), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Icon(icon, color: blue, size: 28), const SizedBox(height: 12),
    Text(value, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
    Text(label, style: const TextStyle(color: Colors.white60)),
  ]));
}

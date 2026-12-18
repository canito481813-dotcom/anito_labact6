import 'package:flutter/material.dart';

import 'demo_auth.dart';
import 'login_screen.dart';
import 'social_media/social_media.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;
  late final List<Widget> pages;

  @override
  void initState() {
    super.initState();
    pages = [
      const _InfoPage(title: 'Home', icon: Icons.home, message: 'Welcome to Campus Connect!'),
      const _CalculatorPage(),
      const _ProfilePage(),
      SocialMediaPage(username: DemoAuth.currentUsername!),
    ];
  }

  void logout() {
    DemoAuth.logout();
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: IndexedStack(index: selectedIndex, children: pages),
        bottomNavigationBar: NavigationBar(
          selectedIndex: selectedIndex,
          onDestinationSelected: (index) => setState(() => selectedIndex = index),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.calculate), label: 'Calculator'),
            NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
            NavigationDestination(icon: Icon(Icons.share), label: 'Social Media'),
          ],
        ),
      );
}

class _InfoPage extends StatelessWidget {
  const _InfoPage({required this.title, required this.icon, required this.message});
  final String title;
  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(title)),
        body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, size: 64, color: Colors.green),
          const SizedBox(height: 12),
          Text(message, style: Theme.of(context).textTheme.titleLarge),
        ])),
      );
}

class _CalculatorPage extends StatefulWidget {
  const _CalculatorPage();
  @override
  State<_CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<_CalculatorPage> {
  final first = TextEditingController();
  final second = TextEditingController();
  String result = '';

  @override
  void dispose() { first.dispose(); second.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Calculator')),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            TextField(controller: first, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'First number', border: OutlineInputBorder())),
            const SizedBox(height: 12),
            TextField(controller: second, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Second number', border: OutlineInputBorder())),
            const SizedBox(height: 16),
            Wrap(spacing: 8, children: [
              for (final op in ['+', '-', '×', '÷'])
                FilledButton.tonal(onPressed: () {
                  final a = double.tryParse(first.text);
                  final b = double.tryParse(second.text);
                  if (a == null || b == null || (op == '÷' && b == 0)) return;
                  final value = switch (op) { '+' => a + b, '-' => a - b, '×' => a * b, _ => a / b };
                  setState(() => result = value.toString());
                }, child: Text(op)),
            ]),
            const SizedBox(height: 16),
            Text(result.isEmpty ? 'Enter two numbers' : 'Result: $result', style: Theme.of(context).textTheme.titleLarge),
          ]),
        ),
      );
}

class _ProfilePage extends StatelessWidget {
  const _ProfilePage();

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Profile')),
        body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
          CircleAvatar(radius: 38, child: Text((DemoAuth.currentUsername ?? '?')[0].toUpperCase(), style: const TextStyle(fontSize: 28))),
          const SizedBox(height: 12),
          Text(DemoAuth.currentUsername ?? '', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 20),
          OutlinedButton.icon(onPressed: () {
            DemoAuth.logout();
            Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (_) => const LoginScreen()), (route) => false);
          }, icon: const Icon(Icons.logout), label: const Text('Log Out')),
        ])),
      );
}

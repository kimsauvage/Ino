import 'package:flutter/material.dart';

import 'data/mock_data.dart';
import 'models/conversation.dart';
import 'screens/agent_screen.dart';
import 'screens/chat_screen.dart';
import 'screens/home_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/welcome_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const InoApp());
}

/// App root: owns the theme mode, the in-memory conversations and the
/// welcome → main navigation.
class InoApp extends StatefulWidget {
  const InoApp({super.key});

  @override
  State<InoApp> createState() => _InoAppState();
}

class _InoAppState extends State<InoApp> {
  final ValueNotifier<ThemeMode> _themeMode =
      ValueNotifier<ThemeMode>(ThemeMode.system);

  /// In-memory store for this template (replaced by a repository later).
  final List<Conversation> _conversations = MockData.sampleConversations();

  bool _showWelcome = true;

  @override
  void dispose() {
    _themeMode.dispose();
    super.dispose();
  }

  void _clearHistory() {
    setState(() => _conversations.clear());
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: _themeMode,
      builder: (context, mode, _) {
        return MaterialApp(
          title: 'Ino',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: mode,
          home: _showWelcome
              ? WelcomeScreen(
                  onStart: () => setState(() => _showWelcome = false),
                )
              : MainShell(
                  conversations: _conversations,
                  themeMode: _themeMode,
                  onClearHistory: _clearHistory,
                ),
        );
      },
    );
  }
}

/// Main shell: bottom navigation (Chats / Agent / Settings) + chat routing.
class MainShell extends StatefulWidget {
  const MainShell({
    super.key,
    required this.conversations,
    required this.themeMode,
    required this.onClearHistory,
  });

  final List<Conversation> conversations;
  final ValueNotifier<ThemeMode> themeMode;
  final VoidCallback onClearHistory;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  void _refresh() => setState(() {});

  void _openChat(Conversation conversation) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ChatScreen(
          conversation: conversation,
          onOpenAgent: _openAgentScreen,
          onChanged: _refresh,
        ),
      ),
    );
  }

  void _openAgentScreen() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => AgentScreen(onStartChat: _startNewChat),
      ),
    );
  }

  void _startNewChat() {
    final conversation = Conversation(
      id: 'c-${DateTime.now().millisecondsSinceEpoch}',
      title: 'New chat',
      updatedAt: DateTime.now(),
    );
    setState(() => widget.conversations.insert(0, conversation));
    _openChat(conversation);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: <Widget>[
          HomeScreen(
            conversations: widget.conversations,
            onOpenConversation: _openChat,
            onNewChat: _startNewChat,
          ),
          AgentScreen(onStartChat: _startNewChat),
          SettingsScreen(
            themeMode: widget.themeMode,
            onClearHistory: widget.onClearHistory,
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_outline),
            activeIcon: Icon(Icons.chat_bubble),
            label: 'Chats',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.smart_toy_outlined),
            activeIcon: Icon(Icons.smart_toy),
            label: 'Agent',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            activeIcon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

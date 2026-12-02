import 'package:flutter/material.dart';
import 'widgets/app_icons.dart';
import 'widgets/transitions.dart';

import 'data/mock_data.dart';
import 'models/conversation.dart';
import 'screens/about_screen.dart';
import 'screens/agent_screen.dart';
import 'screens/appearance_screen.dart';
import 'screens/chat_screen.dart';
import 'screens/files_screen.dart';
import 'screens/help_screen.dart';
import 'screens/home_screen.dart';
import 'screens/language_screen.dart';
import 'screens/login_screen.dart';
import 'screens/memory_screen.dart';
import 'screens/notifications_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/prompts_screen.dart';
import 'screens/search_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/subscription_screen.dart';
import 'screens/tools_screen.dart';
import 'screens/voice_screen.dart';
import 'screens/welcome_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const InoApp());
}

/// App root: owns the theme mode, the accent color, the in-memory
/// conversations and the welcome → main navigation.
class InoApp extends StatefulWidget {
  const InoApp({super.key});

  @override
  State<InoApp> createState() => _InoAppState();
}

class _InoAppState extends State<InoApp> {
  final ValueNotifier<ThemeMode> _themeMode =
      ValueNotifier<ThemeMode>(ThemeMode.system);
  final ValueNotifier<Color> _accentColor =
      ValueNotifier<Color>(DesignTokens.accent);

  /// In-memory store for this template (replaced by a repository later).
  final List<Conversation> _conversations = MockData.sampleConversations();

  bool _showWelcome = true;

  @override
  void dispose() {
    _themeMode.dispose();
    _accentColor.dispose();
    super.dispose();
  }

  void _clearHistory() {
    setState(() => _conversations.clear());
  }

  void _enterApp() {
    setState(() => _showWelcome = false);
  }

  void _signOut() {
    setState(() => _showWelcome = true);
  }

  void _openLogin(BuildContext context) {
    Navigator.of(context).push(
      FadeSlidePageRoute<void>(
        page: LoginScreen(
          onAuthenticated: () {
            _enterApp();
            Navigator.of(context).pop();
          },
          onGoToSignUp: () {
            Navigator.of(context).pop();
            _openSignUp(context);
          },
          onContinueAsGuest: () {
            _enterApp();
            Navigator.of(context).pop();
          },
        ),
      ),
    );
  }

  void _openSignUp(BuildContext context) {
    Navigator.of(context).push(
      FadeSlidePageRoute<void>(
        page: SignUpScreen(
          onAuthenticated: () {
            _enterApp();
            Navigator.of(context).pop();
          },
          onGoToLogin: () {
            Navigator.of(context).pop();
            _openLogin(context);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge(<Listenable>[_themeMode, _accentColor]),
      builder: (context, _) {
        return MaterialApp(
          title: 'Ino',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme(accent: _accentColor.value),
          darkTheme: AppTheme.darkTheme(accent: _accentColor.value),
          themeMode: _themeMode.value,
          home: _showWelcome
              ? WelcomeScreen(
                  onStart: _enterApp,
                  onSignIn: () => _openLogin(context),
                  onSignUp: () => _openSignUp(context),
                )
              : MainShell(
                  conversations: _conversations,
                  themeMode: _themeMode,
                  accentColor: _accentColor,
                  onClearHistory: _clearHistory,
                  onSignOut: _signOut,
                ),
        );
      },
    );
  }
}

/// Main shell: bottom navigation (Chats / Agent / Settings) + routing
/// to every screen of the app.
class MainShell extends StatefulWidget {
  const MainShell({
    super.key,
    required this.conversations,
    required this.themeMode,
    required this.accentColor,
    required this.onClearHistory,
    required this.onSignOut,
  });

  final List<Conversation> conversations;
  final ValueNotifier<ThemeMode> themeMode;
  final ValueNotifier<Color> accentColor;
  final VoidCallback onClearHistory;
  final VoidCallback onSignOut;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  void _refresh() => setState(() {});

  void _openChat(Conversation conversation, {String? initialMessage}) {
    Navigator.of(context).push(
      FadeSlidePageRoute<void>(
        page: ChatScreen(
          conversation: conversation,
          onOpenAgent: _openAgentScreen,
          onOpenVoice: _openVoiceScreen,
          onChanged: _refresh,
          initialMessage: initialMessage,
        ),
      ),
    );
  }

  void _openAgentScreen() {
    Navigator.of(context).push(
      FadeSlidePageRoute<void>(
        page: AgentScreen(
          onStartChat: _startNewChat,
          onOpenPrompts: _openPromptsScreen,
          onOpenTools: _openToolsScreen,
        ),
      ),
    );
  }

  void _openVoiceScreen() {
    Navigator.of(context).push(
      FadeSlidePageRoute<void>(
        page: const VoiceScreen(),
      ),
    );
  }

  void _openSearchScreen() {
    Navigator.of(context).push(
      FadeSlidePageRoute<void>(
        page: SearchScreen(
          conversations: widget.conversations,
          onOpenConversation: (conversation) {
            Navigator.of(context).pop();
            _openChat(conversation);
          },
        ),
      ),
    );
  }

  void _openFilesScreen() {
    Navigator.of(context).push(
      FadeSlidePageRoute<void>(
        page: const FilesScreen(),
      ),
    );
  }

  void _openToolsScreen() {
    Navigator.of(context).push(
      FadeSlidePageRoute<void>(
        page: const ToolsScreen(),
      ),
    );
  }

  void _openPromptsScreen() {
    Navigator.of(context).push(
      FadeSlidePageRoute<void>(
        page: PromptsScreen(
          onUsePrompt: (prompt) {
            Navigator.of(context).pop();
            _startChatWithPrompt(prompt);
          },
        ),
      ),
    );
  }

  void _openProfileScreen() {
    Navigator.of(context).push(
      FadeSlidePageRoute<void>(
        page: ProfileScreen(
          conversations: widget.conversations,
          onSignOut: widget.onSignOut,
          onOpenSubscription: _openSubscriptionScreen,
        ),
      ),
    );
  }

  void _openAppearanceScreen() {
    Navigator.of(context).push(
      FadeSlidePageRoute<void>(
        page: AppearanceScreen(
          themeMode: widget.themeMode,
          accentColor: widget.accentColor,
          onAccentChanged: (color) => widget.accentColor.value = color,
        ),
      ),
    );
  }

  void _openLanguageScreen(
    String current,
    ValueChanged<String> onSelected,
  ) {
    Navigator.of(context).push(
      FadeSlidePageRoute<void>(
        page: LanguageScreen(
          current: current,
          onSelected: (language) {
            onSelected(language);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Language set to $language (local only).')),
            );
          },
        ),
      ),
    );
  }

  void _openNotificationsScreen() {
    Navigator.of(context).push(
      FadeSlidePageRoute<void>(
        page: const NotificationsScreen(),
      ),
    );
  }

  void _openMemoryScreen() {
    Navigator.of(context).push(
      FadeSlidePageRoute<void>(
        page: const MemoryScreen(),
      ),
    );
  }

  void _openSubscriptionScreen() {
    Navigator.of(context).push(
      FadeSlidePageRoute<void>(
        page: const SubscriptionScreen(),
      ),
    );
  }

  void _openHelpScreen() {
    Navigator.of(context).push(
      FadeSlidePageRoute<void>(
        page: const HelpScreen(),
      ),
    );
  }

  void _openAboutScreen() {
    Navigator.of(context).push(
      FadeSlidePageRoute<void>(
        page: const AboutScreen(),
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

  void _startChatWithPrompt(String prompt) {
    final conversation = Conversation(
      id: 'c-${DateTime.now().millisecondsSinceEpoch}',
      title: 'New chat',
      updatedAt: DateTime.now(),
    );
    setState(() => widget.conversations.insert(0, conversation));
    _openChat(conversation, initialMessage: prompt);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: <Widget>[
          HomeScreen(
            conversations: widget.conversations,
            onOpenConversation: (conversation) => _openChat(conversation),
            onNewChat: _startNewChat,
            onOpenSearch: _openSearchScreen,
            onOpenFiles: _openFilesScreen,
            onOpenPrompts: _openPromptsScreen,
            onOpenTools: _openToolsScreen,
            onOpenSettings: () => setState(() => _currentIndex = 2),
            onOpenProfile: _openProfileScreen,
          ),
          AgentScreen(
            onStartChat: _startNewChat,
            onOpenPrompts: _openPromptsScreen,
            onOpenTools: _openToolsScreen,
          ),
          SettingsScreen(
            onClearHistory: widget.onClearHistory,
            onSignOut: widget.onSignOut,
            onOpenProfile: _openProfileScreen,
            onOpenAppearance: _openAppearanceScreen,
            onOpenLanguage: _openLanguageScreen,
            onOpenNotifications: _openNotificationsScreen,
            onOpenMemory: _openMemoryScreen,
            onOpenTools: _openToolsScreen,
            onOpenSubscription: _openSubscriptionScreen,
            onOpenHelp: _openHelpScreen,
            onOpenAbout: _openAboutScreen,
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        iconSize: 28,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: AppIcon(AppIconKind.chat, size: 28),
            activeIcon: AppIcon(AppIconKind.chatFilled, size: 28),
            label: 'Chats',
          ),
          BottomNavigationBarItem(
            icon: AppIcon(AppIconKind.robot, size: 28),
            activeIcon: AppIcon(AppIconKind.robot, size: 28),
            label: 'Agent',
          ),
          BottomNavigationBarItem(
            icon: AppIcon(AppIconKind.settings, size: 28),
            activeIcon: AppIcon(AppIconKind.settings, size: 28),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

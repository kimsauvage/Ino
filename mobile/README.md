# Ino — Mobile App (Flutter template)

AI agent chat app template: one codebase for Android and iOS, built with
Flutter (Dart). This is a **UI template only** — the chat works with a local
mock agent. No backend, no account, no network calls.

Design is inspired by the Muse app (Meta's AI assistant): soft neutral
surfaces, a rounded composer with a hairline border, pill buttons, a clear
title hierarchy and a clean side menu. Editorial and minimal: warm paper
background, warm ink text, hairlines instead of shadows, and ONE restrained
amber accent. All tokens live in `lib/theme/design_tokens.dart`; the theme
in `lib/theme/app_theme.dart` applies them. Icons are drawn in code
(`lib/widgets/app_icons.dart`, 24×24 grid, 1.75 stroke, outline style) and
the mascot Ino is drawn in code too (`lib/widgets/mascot.dart`).

## Screens

| Screen | File | What it shows |
|---|---|---|
| Welcome / onboarding | `lib/screens/welcome_screen.dart` | Mascot Ino (happy), tagline, feature highlights, sign in / create account / guest |
| Sign in | `lib/screens/login_screen.dart` | Email + password, Google/Apple (mock), forgot password, guest |
| Create account | `lib/screens/signup_screen.dart` | Name, email, password, confirm, validation |
| Chats (home) | `lib/screens/home_screen.dart` | Side menu (drawer), search field, past conversations, new chat, search + files shortcuts |
| Chat | `lib/screens/chat_screen.dart` | Message bubbles with entry animation, mascot typing indicator, suggestion chips, composer (text + mic + send), voice mode |
| Voice | `lib/screens/voice_screen.dart` | Full-screen voice conversation: the mascot Ino animated per state (listening / thinking / speaking), waveform, transcript, end button |
| Search | `lib/screens/search_screen.dart` | Live search across conversations and messages |
| Files | `lib/screens/files_screen.dart` | Attachments list (PDF, image, audio…) with type icons and sizes |
| Agent | `lib/screens/agent_screen.dart` | Agent card, capability cards, how it works, prompts + tools shortcuts |
| Prompts | `lib/screens/prompts_screen.dart` | Prompt library grouped by category, tap to start a chat with it |
| Tools | `lib/screens/tools_screen.dart` | Integrations list (web search, files, calendar…) with on/off toggles |
| Profile | `lib/screens/profile_screen.dart` | User avatar, name, email, stats, edit profile, agent card, sign out |
| Subscription | `lib/screens/subscription_screen.dart` | Free vs Pro plan cards, features, upgrade (mock) |
| Memory | `lib/screens/memory_screen.dart` | Saved facts the agent remembers, add / delete |
| Notifications | `lib/screens/notifications_screen.dart` | Notifications list, unread badges, mark all read |
| Settings | `lib/screens/settings_screen.dart` | Hub: profile, subscription, appearance, language, voice, notifications, memory, tools, help, about, data, sign out |
| Appearance | `lib/screens/appearance_screen.dart` | Theme (light/dark/system) + one accent only: Amber or Ink, with preview |
| Language | `lib/screens/language_screen.dart` | Language picker list |
| Help & support | `lib/screens/help_screen.dart` | FAQ accordion + contact support |
| About | `lib/screens/about_screen.dart` | App icon, version, terms, privacy, open source licenses |

Bottom navigation ties it together: **Chats / Agent / Settings**.

## Project structure

```text
mobile/
├── pubspec.yaml            # name: ino_mobile, deps: flutter, cupertino_icons
├── README.md               # this file
├── assets/
│   ├── icon/
│   │   └── app_icon.png    # 1024×1024 app icon (navy + amber)
│   └── images/
│       └── agent_avatar.png # agent avatar used across the app
└── lib/
    ├── main.dart           # entry point, theme + accent state, auth flow, navigation
    ├── theme/
    │   ├── design_tokens.dart  # colors, typography, spacing, radii, shadows (single source of truth)
    │   └── app_theme.dart  # light/dark ThemeData built from the tokens
    ├── models/
    │   ├── conversation.dart
    │   └── message.dart
    ├── data/
    │   └── mock_data.dart  # sample conversations + mock agent replies
    ├── screens/
    │   ├── welcome_screen.dart
    │   ├── login_screen.dart
    │   ├── signup_screen.dart
    │   ├── home_screen.dart
    │   ├── chat_screen.dart
    │   ├── voice_screen.dart
    │   ├── search_screen.dart
    │   ├── files_screen.dart
    │   ├── agent_screen.dart
    │   ├── prompts_screen.dart
    │   ├── tools_screen.dart
    │   ├── profile_screen.dart
    │   ├── subscription_screen.dart
    │   ├── memory_screen.dart
    │   ├── notifications_screen.dart
    │   ├── settings_screen.dart
    │   ├── appearance_screen.dart
    │   ├── language_screen.dart
    │   ├── help_screen.dart
    │   └── about_screen.dart
    └── widgets/
        ├── app_icons.dart      # custom vector icon set (24×24, 1.75 stroke, outline)
        ├── mascot.dart         # mascot Ino, drawn in code (idle/listening/thinking/speaking/happy, 3D tilt, tap reactions)
        ├── pressable.dart      # Pressable (spring press effect) + FadeSlideIn (entry animation)
        ├── transitions.dart    # FadeSlidePageRoute (fade + 12 px slide)
        ├── agent_avatar.dart   # asset avatar with drawn-mascot fallback
        ├── message_bubble.dart
        ├── composer.dart
        ├── conversation_tile.dart
        └── typing_indicator.dart
```

## How to run

Prerequisites: Flutter SDK 3.22+ (stable).

```bash
cd mobile
flutter pub get
flutter run            # Android emulator / iOS simulator / real device
```

To build release binaries:

```bash
flutter build apk      # Android
flutter build ios      # iOS (macOS + Xcode required)
```

> **Platform folders:** this template ships `lib/` + `pubspec.yaml` only.
> `android/` and `ios/` are generated by Flutter. If you clone this repo
> and they are missing, run `flutter create .` inside `mobile/` — it
> creates the platform folders without touching `lib/`.

## App icon & agent avatar

- `assets/icon/app_icon.png` — 1024×1024 launcher icon source: flat solid
  ink square, one small amber diamond mark (outline + center dot), generous
  negative space, no text, no glow.
- `assets/images/agent_avatar.png` — 512×512 agent avatar: the same amber
  diamond mark, small and centered on a warm paper background. Shown in
  chat bubbles, app bars, the welcome screen, the agent screen and the
  profile screen. If the file is missing at runtime, the UI falls back to
  the drawn mascot Ino automatically.

Generate the native launcher icons from the app icon:

```bash
cd mobile
flutter pub get
dart run flutter_launcher_icons
```

> The icon files are binary and are not pushed by the automated template
> tooling — add `assets/icon/app_icon.png` and
> `assets/images/agent_avatar.png` to the repo (GitHub web upload or a
> local `git push`) before running the command above.

## Design system

- **Palette**: warm paper `#FAF7F1`, ink `#1C1917`, hairlines `#E7E0D3`,
  one amber accent `#B07E2E` (dark: `#D9A441` on `#171310`). Muted
  semantic colors (success `#5F7D5A`, error `#B0512F`). No gradients,
  no glow, no saturated colors.
- **Typography**: Sora for display/titles (geometric, characterful) +
  Inter for body/labels, via the `google_fonts` package — display 34 /
  headline 26 / title 21 / 17 / body 16 / caption 12, tight
  letter-spacing on titles (−0.5 to −0.6).
- **Spacing**: strict 4/8 pt grid, generous rhythm — page padding 20×24,
  list tiles 56 high, section gaps 24–32. **Radii**: cards 16, inputs 24,
  buttons/chips pill, bubbles 18. **Elevation**: flat; one subtle
  shadow token for floating elements only.
- **Icons**: `AppIcon(AppIconKind.chat)` — custom-drawn, one consistent
  outline style, default size 26 (nav/app bar 28, inline 22), touch
  targets ≥ 44 pt. Brand glyphs (Apple, Google) still use Material icons.
- **Mascot**: `Mascot(state: MascotState.happy, size: 136)` — a soft
  pebble character with big expressive eyes, small smile, tiny arms and
  amber feet; idle breathing + blinking, Matrix4 tilt following the
  finger, tap = jump + wave + happy expression. Used on welcome, in chat
  (avatar + typing), on the voice screen and in empty states.
- **Micro-interactions**: `Pressable` wraps every tappable element
  (scale 0.96 + spring return + faint ripple); messages enter with
  `FadeSlideIn`; screens transition with `FadeSlidePageRoute`.

## What is mock vs real

| Mock (template) | Real (next steps) |
|---|---|
| Sample conversations in `lib/data/mock_data.dart` | Repository + local DB / backend API |
| `MockData.mockReplyFor()` canned replies | Real agent API (streaming, tools, memory) |
| Typing indicator = fixed 1.2 s delay | Real "thinking" state from the agent |
| Voice screen cycles mock states | Speech-to-text + text-to-speech |
| Sign in / sign up accept any valid input | Real auth (backend / OAuth) |
| Language / voice / tools / memory stored in memory only | Persisted with `shared_preferences` / local DB |
| Subscription upgrade is a dialog | StoreKit / Google Play Billing |
| Welcome screen shown on every launch | Persist "onboarded" flag, skip after first run |

## Next steps (logic / backend)

1. **State management**: move the in-memory conversation list out of
   `main.dart` into a repository + a state solution (`provider` or `riverpod`).
2. **Agent API client**: replace `mockReplyFor()` with a streaming HTTP/WebSocket
   client to the backend (see `../backend/`).
3. **Persistence**: save conversations locally (e.g. `drift`/`hive`) and the
   onboarding + settings flags (`shared_preferences`).
4. **Voice**: wire the voice screen to real speech-to-text and TTS packages.
5. **Auth**: connect sign-in / sign-up to the real backend.
6. **Payments**: connect the subscription screen to the stores.
7. **Tests**: add widget tests for the chat flow (send → typing → reply).

## Dependencies

Only the Flutter SDK, `cupertino_icons`, `google_fonts` (Sora + Inter,
downloaded at first run — an internet connection is needed once) and the
`flutter_launcher_icons` dev tool. No heavy packages, so the template
builds after `flutter pub get`.

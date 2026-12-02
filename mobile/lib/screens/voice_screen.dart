import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/agent_avatar.dart';

/// Full-screen voice conversation (mock).
///
/// Animated pulsing orb, fake waveform, cycling states
/// (Listening → Thinking → Speaking) and mock transcript lines.
class VoiceScreen extends StatefulWidget {
  const VoiceScreen({super.key});

  @override
  State<VoiceScreen> createState() => _VoiceScreenState();
}

enum _VoiceState { listening, thinking, speaking }

class _VoiceScreenState extends State<VoiceScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;
  late final Timer _stateTimer;
  late final Timer _waveTimer;
  _VoiceState _state = _VoiceState.listening;
  final List<double> _bars =
      List<double>.generate(24, (_) => 0.3 + math.Random().nextDouble() * 0.7);
  final List<String> _transcript = <String>[
    'You: "Plan my weekend in Casablanca."',
  ];

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);
    _stateTimer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!mounted) return;
      setState(() {
        _state = _VoiceState.values[
            (_state.index + 1) % _VoiceState.values.length];
        if (_state == _VoiceState.speaking &&
            _transcript.length == 1) {
          _transcript.add(
            'Ino: "Here is a plan: Saturday morning in the old medina, '
            'lunch by the Corniche, and Sunday at Parc de la Ligue Arabe."',
          );
        }
      });
    });
    _waveTimer = Timer.periodic(const Duration(milliseconds: 180), (_) {
      if (!mounted) return;
      setState(() {
        for (var i = 0; i < _bars.length; i++) {
          final target = _state == _VoiceState.listening
              ? 0.15 + math.Random().nextDouble() * 0.35
              : 0.3 + math.Random().nextDouble() * 0.7;
          _bars[i] = target;
        }
      });
    });
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _stateTimer.cancel();
    _waveTimer.cancel();
    super.dispose();
  }

  String get _stateLabel {
    switch (_state) {
      case _VoiceState.listening:
        return 'Listening…';
      case _VoiceState.thinking:
        return 'Thinking…';
      case _VoiceState.speaking:
        return 'Speaking…';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text('Voice', style: theme.textTheme.titleLarge),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.more_horiz),
            tooltip: 'Voice options',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Voice settings live in Settings → Voice.'),
                ),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: <Widget>[
              const Spacer(),
              ScaleTransition(
                scale: Tween<double>(begin: 0.94, end: 1.06).animate(
                  CurvedAnimation(
                    parent: _pulseController,
                    curve: Curves.easeInOut,
                  ),
                ),
                child: Container(
                  width: 180,
                  height: 180,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: <Color>[AppColors.navy, AppColors.navyLight],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                        color: AppColors.amber.withOpacity(0.35),
                        blurRadius: 32,
                        spreadRadius: 4,
                      ),
                    ],
                  ),
                  child: const Center(
                    child: AgentAvatar(size: 96),
                  ),
                ),
              ),
              const SizedBox(height: 28),
              Text(_stateLabel, style: theme.textTheme.titleLarge),
              const SizedBox(height: 8),
              Text(
                _state == _VoiceState.listening
                    ? 'Tap the button and just talk.'
                    : _state == _VoiceState.thinking
                        ? 'Ino is thinking about your request.'
                        : 'Ino is answering you out loud.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 32),
              SizedBox(
                height: 48,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: _bars.map((h) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 2),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        width: 4,
                        height: 48 * h,
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary.withOpacity(0.7),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: ListView(
                  children: _transcript.map((line) {
                    final isUser = line.startsWith('You:');
                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isUser
                            ? AppColors.navy
                            : (isDark
                                ? AppColors.darkSurfaceMuted
                                : AppColors.lightSurfaceMuted),
                        borderRadius: BorderRadius.circular(AppRadius.lg),
                      ),
                      child: Text(
                        line,
                        style: TextStyle(
                          color: isUser
                              ? Colors.white
                              : theme.colorScheme.onSurface,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: 72,
                height: 72,
                child: ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.danger,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.zero,
                    shape: const CircleBorder(),
                    minimumSize: const Size(72, 72),
                  ),
                  child: const Icon(Icons.call_end, size: 32),
                ),
              ),
              const SizedBox(height: 8),
              Text('End', style: theme.textTheme.bodySmall),
            ],
          ),
        ),
      ),
    );
  }
}

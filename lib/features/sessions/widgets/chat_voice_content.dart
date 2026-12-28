import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../model/chat_message_model.dart';
import '../viewmodel/voice_playback_cubit.dart';
import '../viewmodel/voice_playback_state.dart';
import 'chat_text.dart';

/// رسالة صوتية: زر تشغيل تركوازي، وموجة يتلوّن منها ما سُمع، والمدة.
class ChatVoiceContent extends StatelessWidget {
  const ChatVoiceContent({super.key, required this.message});

  /// أطوال أعمدة الموجة نسبةً لارتفاعها (شكل ثابت للعرض).
  static const _wave = [0.4, 0.7, 0.5, 0.9, 0.6, 1.0, 0.8, 0.5, 0.7, 0.4];

  final ChatMessageModel message;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final mine = message.isMine;
    final total = message.attachment?.duration ?? Duration.zero;
    final playback = context.select<VoicePlaybackCubit, VoicePlaybackState>(
      (c) => c.state,
    );
    final playing = playback.playingId == message.id;
    final progress = playing && total > Duration.zero
        ? playback.position.inMilliseconds / total.inMilliseconds
        : 0.0;
    final heard = mine ? colors.onPrimary : colors.secondary;
    final rest = (mine ? colors.onPrimary : colors.outline).withValues(
      alpha: 0.4,
    );
    return Semantics(
      label: l10n.sessionChatVoice(context.clock(total)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.md,
        children: [
          IconButton.filled(
            onPressed: () => context.read<VoicePlaybackCubit>().toggle(message),
            tooltip: playing ? l10n.sessionChatPause : l10n.sessionChatPlay,
            style: IconButton.styleFrom(
              backgroundColor: colors.secondary,
              foregroundColor: colors.onSecondary,
            ),
            icon: Icon(playing ? Icons.pause : Icons.play_arrow),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: AppSpacing.xs,
            children: [
              for (final (i, height) in _wave.indexed)
                Container(
                  width: AppSizes.voiceWaveBar,
                  height: AppSizes.voiceWaveHeight * height,
                  decoration: BoxDecoration(
                    color: i / _wave.length < progress ? heard : rest,
                    borderRadius: AppRadius.pillAll,
                  ),
                ),
            ],
          ),
          Text(
            context.clock(playing ? playback.position : total),
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: mine ? colors.onPrimary : colors.onSurfaceVariant,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}

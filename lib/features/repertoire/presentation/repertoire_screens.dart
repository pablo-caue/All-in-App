import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../shared/mock/mock_data.dart';

class RepertoireScreen extends StatelessWidget {
  const RepertoireScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Repertório',
      child: ListView(
        children: [
          Text('Domingo, 18 de maio', style: AppTextStyles.displayLarge),
          Text('Culto da Família • 19h30', style: AppTextStyles.bodyMedium),
          const SizedBox(height: 18),
          for (final song in MockData.songs)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: AppCard(
                onTap: () => context.push('/repertoire/${song.id}'),
                child: Row(
                  children: [
                    AppBadge(label: '${song.order}'),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(song.title, style: AppTextStyles.headingMedium),
                          Text('${song.artist} • Tom ${song.key} • ${song.bpm} BPM', style: AppTextStyles.bodyMedium),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class SongDetailScreen extends StatelessWidget {
  const SongDetailScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context) {
    final song = MockData.songs.firstWhere((item) => item.id == id);
    return AppScaffold(
      title: 'Música',
      showBack: true,
      child: ListView(
        children: [
          Text(song.title, style: AppTextStyles.displayLarge),
          Text(song.artist, style: AppTextStyles.bodyLarge),
          const SizedBox(height: 18),
          AppCard(child: Text('Tom ${song.key} • ${song.bpm} BPM • Ordem ${song.order}', style: AppTextStyles.headingMedium)),
          const SizedBox(height: 12),
          AppCard(child: Text('${song.notes}\n\nConteúdo disponível mediante autorização.', style: AppTextStyles.bodyLarge)),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              AppSecondaryButton(label: 'Cifra', icon: Icons.description_outlined, onPressed: () {}),
              AppSecondaryButton(label: 'Letra', icon: Icons.lyrics_outlined, onPressed: () {}),
              AppSecondaryButton(label: 'Áudio guia', icon: Icons.play_arrow, onPressed: () {}),
              AppSecondaryButton(label: 'Vídeo', icon: Icons.video_library_outlined, onPressed: () {}),
              AppPrimaryButton(label: 'Favoritar', icon: Icons.favorite, onPressed: () {}),
            ],
          ),
        ],
      ),
    );
  }
}

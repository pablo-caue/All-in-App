import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:video_player/video_player.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_widgets.dart';

class LivesScreen extends StatelessWidget {
  const LivesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const lives = [
      _LiveArchive(
        title: 'Fé que Move',
        speaker: 'Pr. Samuel',
        duration: '42 min',
        date: 'Domingo',
        colors: [Color(0xFF1F2A44), Color(0xFFB77855), Color(0xFFF0C46B)],
      ),
      _LiveArchive(
        title: 'Casa de Oração',
        speaker: 'Pra. Helena',
        duration: '38 min',
        date: 'Quarta',
        colors: [Color(0xFF24382E), Color(0xFF7A8E77), Color(0xFFE8DED0)],
      ),
      _LiveArchive(
        title: 'Graça no Caminho',
        speaker: 'Ministério All In',
        duration: '51 min',
        date: 'Domingo',
        colors: [Color(0xFF3B2535), Color(0xFFC9902E), Color(0xFFFFFCF6)],
      ),
    ];

    return AppScaffold(
      title: 'Lives antigas',
      child: ListView(
        physics: const BouncingScrollPhysics(),
        children: [
          const AppSectionHeader(title: 'MENSAGENS RECENTES'),
          const SizedBox(height: AppSpacing.md),
          for (final live in lives)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.md),
              child: _LiveArchiveCard(live: live),
            ),
        ],
      ),
    );
  }
}

class _LiveArchiveCard extends StatelessWidget {
  const _LiveArchiveCard({required this.live});

  final _LiveArchive live;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: EdgeInsets.zero,
      onTap: () {},
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Stack(
            children: [
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: live.colors,
                    ),
                  ),
                ),
              ),
              Positioned(
                right: -42,
                top: 18,
                child: Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.cream.withValues(alpha: 0.20),
                  ),
                ),
              ),
              Positioned(
                left: 18,
                top: 18,
                child: AppBadge(label: live.duration, color: AppColors.cream),
              ),
              Positioned(
                left: 20,
                right: 20,
                bottom: 20,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            live.title,
                            style: AppTextStyles.headingLarge.copyWith(
                              color: AppColors.cream,
                              fontSize: 30,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '${live.speaker} • ${live.date}',
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.cream.withValues(alpha: 0.82),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: AppColors.cream,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.play_arrow_rounded,
                        color: AppColors.ink,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LiveArchive {
  const _LiveArchive({
    required this.title,
    required this.speaker,
    required this.duration,
    required this.date,
    required this.colors,
  });

  final String title;
  final String speaker;
  final String duration;
  final String date;
  final List<Color> colors;
}

class LiveDetailScreen extends StatelessWidget {
  const LiveDetailScreen({super.key});

  static final _youtubeUri = Uri.parse(
    'https://www.youtube.com/watch?v=wZr-PD9yhj0&t=1017s',
  );

  Future<void> _openYoutube(BuildContext context) async {
    final opened = await launchUrl(
      _youtubeUri,
      mode: LaunchMode.externalApplication,
    );
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Não foi possível abrir o YouTube.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Último culto',
      showBack: true,
      child: ListView(
        physics: const BouncingScrollPhysics(),
        children: [
          AppCard(
            padding: EdgeInsets.zero,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: const AspectRatio(
                aspectRatio: 16 / 9,
                child: _LiveVideoPlayer(),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          const AppBadge(label: 'Transmitido em 12 de julho de 2026'),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Estou aprendendo a confiar',
            style: AppTextStyles.displayLarge.copyWith(fontSize: 40),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Uma mensagem para rever com calma, lembrar dos pontos principais e continuar meditando durante a semana.',
            style: AppTextStyles.bodyLarge.copyWith(height: 1.45),
          ),
          const SizedBox(height: AppSpacing.xl),
          AppCard(
            child: Row(
              children: [
                const Icon(Icons.schedule_rounded, color: AppColors.gold),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child:
                      Text('Duração da live', style: AppTextStyles.bodyLarge),
                ),
                Text(
                  '2h30',
                  style: AppTextStyles.headingMedium.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          AppPrimaryButton(
            label: 'Abrir live no YouTube',
            icon: Icons.open_in_new_rounded,
            onPressed: () => _openYoutube(context),
          ),
        ],
      ),
    );
  }
}

class _LiveVideoPlayer extends StatefulWidget {
  const _LiveVideoPlayer();

  @override
  State<_LiveVideoPlayer> createState() => _LiveVideoPlayerState();
}

class _LiveVideoPlayerState extends State<_LiveVideoPlayer> {
  VideoPlayerController? _controller;
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    _setupVideo();
  }

  Future<void> _setupVideo() async {
    final controller = VideoPlayerController.asset(
      'assets/videos/last_service.mp4',
    );
    _controller = controller;

    try {
      await controller.initialize();
      await controller.setLooping(true);
      await controller.setVolume(0);
      await controller.play();
      if (mounted) {
        setState(() => _ready = true);
      }
    } catch (_) {
      await controller.dispose();
      if (mounted) {
        setState(() {
          _controller = null;
          _ready = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    if (!_ready || controller == null) {
      return Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/last_service.webp', fit: BoxFit.cover),
          DecoratedBox(
            decoration: BoxDecoration(
              color: AppColors.black.withValues(alpha: 0.22),
            ),
          ),
          const Center(
            child: Icon(
              Icons.play_arrow_rounded,
              color: AppColors.cream,
              size: 58,
            ),
          ),
        ],
      );
    }

    return Stack(
      fit: StackFit.expand,
      children: [
        FittedBox(
          fit: BoxFit.cover,
          child: SizedBox(
            width: controller.value.size.width,
            height: controller.value.size.height,
            child: VideoPlayer(controller),
          ),
        ),
        Align(
          alignment: Alignment.bottomRight,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              decoration: BoxDecoration(
                color: AppColors.black.withValues(alpha: 0.42),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                '2h30',
                style: AppTextStyles.label.copyWith(
                  color: AppColors.cream,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

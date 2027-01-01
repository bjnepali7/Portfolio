import 'package:material_ui/material_ui.dart';
import 'package:portfolio_app/extension.dart';
import 'package:portfolio_app/styles/app_colors.dart';
import 'package:portfolio_app/styles/app_text_styles.dart';

class ConnectionScreen extends StatelessWidget {
  const ConnectionScreen({
    super.key,
    required this.isChecking,
    required this.hasError,
    required this.onRetry,
  });

  final bool isChecking;
  final bool hasError;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final title = hasError
        ? 'Connection check failed'
        : isChecking
        ? 'Connecting to your portfolio'
        : 'Waiting for internet connection';
    final message = hasError
        ? 'We could not check your connection. Please try again.'
        : 'Your portfolio will be ready as soon as you are back online.';

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Container(
                padding: const EdgeInsets.all(32),
                decoration: _panelDecoration,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 76,
                      height: 76,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.primary.withValues(alpha: 0.16),
                      ),
                      child: Icon(
                        hasError ? Icons.wifi_off_rounded : Icons.cloud_off,
                        size: 38,
                        color: AppColors.primaryLight,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.errorTitle,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      message,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.centeredMessage,
                    ),
                    const SizedBox(height: 24),
                    if (!hasError) ...[
                      const SizedBox(
                        width: 26,
                        height: 26,
                        child: CircularProgressIndicator(
                          strokeWidth: 3,
                          color: AppColors.primaryLight,
                        ),
                      ),
                      const SizedBox(height: 22),
                    ],
                    FilledButton.icon(
                      onPressed: onRetry,
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text('Try again'),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: AppColors.textOnPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ProjectLinkErrorScreen extends StatelessWidget {
  const ProjectLinkErrorScreen({
    super.key,
    required this.link,
    required this.onRetry,
    required this.onBack,
  });

  final ProjectLink link;
  final VoidCallback onRetry;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Container(
                padding: const EdgeInsets.all(32),
                decoration: _panelDecoration,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.link_off_rounded,
                      size: 52,
                      color: AppColors.primaryLight,
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'This link could not be opened',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.errorTitle,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'We ran into a problem opening ${link.title}. Check your connection or try again.',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.centeredMessage,
                    ),
                    const SizedBox(height: 24),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      alignment: WrapAlignment.center,
                      children: [
                        FilledButton.icon(
                          onPressed: onRetry,
                          icon: const Icon(Icons.refresh_rounded),
                          label: const Text('Try link again'),
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: AppColors.textOnPrimary,
                          ),
                        ),
                        OutlinedButton(
                          onPressed: onBack,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.textPrimary,
                            side: const BorderSide(
                              color: AppColors.primaryLight,
                            ),
                          ),
                          child: const Text('Back to portfolio'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class PortfolioNavigationBar extends StatelessWidget {
  const PortfolioNavigationBar({
    super.key,
    required this.onHome,
    required this.onAbout,
    required this.onProjects,
    required this.onSkills,
    required this.onContact,
    required this.onDownload,
  });

  final VoidCallback onHome;
  final VoidCallback onAbout;
  final VoidCallback onProjects;
  final VoidCallback onSkills;
  final VoidCallback onContact;
  final VoidCallback onDownload;

  @override
  Widget build(BuildContext context) {
    final showFullNavigation = context.width >= 1100;
    final useIconForResume = context.width < 420;
    final links = [
      _NavItem('Home', onHome),
      _NavItem('About', onAbout),
      _NavItem('Projects', onProjects),
      _NavItem('Skills', onSkills),
      _NavItem('Contact', onContact),
    ];

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: context.width < 400
            ? 12
            : context.width < 900
            ? 20
            : 34,
        vertical: context.width < 400 ? 12 : 18,
      ),
      child: Row(
        children: [
          const Icon(Icons.code_rounded, color: AppColors.primary, size: 25),
          const SizedBox(width: 8),
          Text(
            context.width < 360 ? 'Bijay' : 'Bijay Nepali',
            style: AppTextStyles.brand,
          ),
          const Spacer(),
          if (showFullNavigation)
            ...links.map(
              (item) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: TextButton(
                  onPressed: item.onTap,
                  child: Text(item.label, style: AppTextStyles.navigation),
                ),
              ),
            )
          else
            PopupMenuButton<_NavItem>(
              tooltip: 'Open navigation menu',
              icon: const Icon(
                Icons.menu_rounded,
                color: AppColors.textPrimary,
              ),
              color: AppColors.surfaceLight,
              onSelected: (item) => item.onTap(),
              itemBuilder: (context) => links
                  .map(
                    (item) => PopupMenuItem<_NavItem>(
                      value: item,
                      child: Text(item.label, style: AppTextStyles.menuItem),
                    ),
                  )
                  .toList(),
            ),
          const SizedBox(width: 6),
          if (useIconForResume)
            IconButton(
              tooltip: 'Download CV',
              onPressed: onDownload,
              icon: const Icon(Icons.download_rounded),
              color: AppColors.textPrimary,
            )
          else
            OutlinedButton.icon(
              onPressed: onDownload,
              icon: const Icon(Icons.download_rounded, size: 15),
              label: const Text('Download CV'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.textPrimary,
                side: const BorderSide(color: AppColors.primary),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                textStyle: AppTextStyles.buttonSmall,
              ),
            ),
        ],
      ),
    );
  }
}

class _NavItem {
  const _NavItem(this.label, this.onTap);

  final String label;
  final VoidCallback onTap;
}

class PortfolioHeroSection extends StatelessWidget {
  const PortfolioHeroSection({
    super.key,
    required this.sectionKey,
    required this.onProjects,
    required this.onOpenGitHub,
  });

  final GlobalKey sectionKey;
  final VoidCallback onProjects;
  final VoidCallback onOpenGitHub;

  @override
  Widget build(BuildContext context) {
    final isMobile = context.width < 720;
    final horizontalPadding = context.isMobile ? 24.0 : 54.0;
    final illustrationHeight = ((context.width - horizontalPadding * 2) / 0.78)
        .clamp(180.0, 250.0)
        .toDouble();
    return Container(
      key: sectionKey,
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        context.isMobile ? 24 : 54,
        26,
        context.isMobile ? 24 : 54,
        36,
      ),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.borderSubtle)),
        gradient: RadialGradient(
          center: Alignment(0.65, 0.35),
          radius: 0.9,
          colors: [AppColors.backgroundGlow, AppColors.transparent],
        ),
      ),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _HeroCopy(onProjects: onProjects, onOpenGitHub: onOpenGitHub),
                const SizedBox(height: 12),
                _HeroIllustration(height: illustrationHeight),
              ],
            )
          : Row(
              children: [
                Expanded(
                  flex: 6,
                  child: _HeroCopy(
                    onProjects: onProjects,
                    onOpenGitHub: onOpenGitHub,
                  ),
                ),
                const Expanded(flex: 5, child: _HeroIllustration(height: 300)),
              ],
            ),
    );
  }
}

class _HeroCopy extends StatelessWidget {
  const _HeroCopy({required this.onProjects, required this.onOpenGitHub});

  final VoidCallback onProjects;
  final VoidCallback onOpenGitHub;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 6),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.primary.withValues(alpha: 0.8)),
            borderRadius: BorderRadius.circular(30),
            color: AppColors.primary.withValues(alpha: 0.08),
          ),
          child: const Text(
            '‹ Flutter Developer',
            style: AppTextStyles.heroBadge,
          ),
        ),
        const SizedBox(height: 16),
        Text.rich(
          TextSpan(
            style: AppTextStyles.heroTitle.copyWith(
              fontSize: context.width < 400
                  ? 30
                  : context.width < 650
                  ? 34
                  : 43,
            ),
            children: const [
              TextSpan(text: "Hi, I'm "),
              TextSpan(
                text: 'Bijay Nepali',
                style: AppTextStyles.heroTitleAccent,
              ),
              TextSpan(text: ' 👋\nFlutter Developer'),
            ],
          ),
        ),
        const SizedBox(height: 14),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 470),
          child: Text(
            'I love building beautiful, fast and user-friendly mobile applications. Passionate about Flutter, clean code and modern technologies.',
            style: AppTextStyles.heroBody,
          ),
        ),
        const SizedBox(height: 18),
        Wrap(
          spacing: 12,
          runSpacing: 10,
          children: [
            FilledButton.icon(
              onPressed: onProjects,
              icon: const Icon(Icons.arrow_forward_rounded, size: 16),
              label: const Text('View My Projects'),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.textOnPrimary,
              ),
            ),
            OutlinedButton.icon(
              onPressed: onOpenGitHub,
              icon: const Icon(Icons.code_rounded, size: 16),
              label: const Text('GitHub'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.textPrimary,
                side: const BorderSide(color: AppColors.textMuted),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        const Row(
          children: [
            Icon(Icons.code_rounded, size: 17, color: AppColors.textPrimary),
            SizedBox(width: 14),
            Icon(
              Icons.work_outline_rounded,
              size: 17,
              color: AppColors.textPrimary,
            ),
            SizedBox(width: 14),
            Icon(
              Icons.mail_outline_rounded,
              size: 17,
              color: AppColors.textPrimary,
            ),
          ],
        ),
      ],
    );
  }
}

class _HeroIllustration extends StatelessWidget {
  const _HeroIllustration({required this.height});

  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: height * 0.78,
            height: height * 0.78,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.primaryDeep],
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.4),
                  blurRadius: 60,
                  spreadRadius: 8,
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 0,
            child: Container(
              width: height * 0.7,
              height: height * 0.68,
              decoration: BoxDecoration(
                color: AppColors.surfaceHero,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(height * 0.34),
                  bottom: const Radius.circular(20),
                ),
                border: Border.all(color: AppColors.white12),
              ),
              child: Icon(
                Icons.flutter_dash_rounded,
                size: height * 0.42,
                color: AppColors.flutterBlue,
              ),
            ),
          ),
          Positioned(
            top: height * 0.08,
            left: 18,
            child: const _FloatingWord('Build\nInnovate\nGrow'),
          ),
          Positioned(
            right: 12,
            top: height * 0.18,
            child: const Icon(
              Icons.auto_awesome,
              color: AppColors.primaryLight,
              size: 26,
            ),
          ),
        ],
      ),
    );
  }
}

class _FloatingWord extends StatelessWidget {
  const _FloatingWord(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(text, style: AppTextStyles.floatingNote);
  }
}

class AboutAndStack extends StatelessWidget {
  const AboutAndStack({
    super.key,
    required this.sectionKey,
    required this.onLearnMore,
  });

  final GlobalKey sectionKey;
  final VoidCallback onLearnMore;

  @override
  Widget build(BuildContext context) {
    final isWide = context.width >= 760;
    return Padding(
      key: sectionKey,
      padding: EdgeInsets.all(context.isMobile ? 20 : 30),
      child: isWide
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Expanded(flex: 3, child: _AboutIllustration()),
                const SizedBox(width: 26),
                Expanded(flex: 4, child: _AboutCopy(onLearnMore: onLearnMore)),
                Container(
                  width: 1,
                  height: 160,
                  color: AppColors.aboutDivider,
                  margin: const EdgeInsets.symmetric(horizontal: 24),
                ),
                const Expanded(flex: 4, child: _TechStack()),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _AboutIllustration(),
                const SizedBox(height: 22),
                _AboutCopy(onLearnMore: onLearnMore),
                const SizedBox(height: 22),
                const _TechStack(),
              ],
            ),
    );
  }
}

class _AboutIllustration extends StatelessWidget {
  const _AboutIllustration();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 165,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: const LinearGradient(
          colors: [AppColors.aboutGradientStart, AppColors.aboutGradientEnd],
        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final laptopWidth = (constraints.maxWidth - 28)
              .clamp(0.0, 210.0)
              .toDouble();
          return Stack(
            alignment: Alignment.center,
            children: [
              Positioned(
                bottom: 14,
                child: Container(
                  width: laptopWidth,
                  height: 86,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceLaptop,
                    border: Border.all(color: AppColors.white24),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.flutter_dash_rounded,
                    size: 48,
                    color: AppColors.flutterBlue,
                  ),
                ),
              ),
              const Positioned(
                top: 24,
                right: 30,
                child: Icon(
                  Icons.spa_rounded,
                  size: 42,
                  color: AppColors.plantGreen,
                ),
              ),
              const Positioned(
                bottom: 16,
                right: 24,
                child: Icon(
                  Icons.flutter_dash_rounded,
                  size: 39,
                  color: AppColors.flutterBlueLight,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _AboutCopy extends StatelessWidget {
  const _AboutCopy({required this.onLearnMore});

  final VoidCallback onLearnMore;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionBadge('About Me'),
        const SizedBox(height: 8),
        const Text(
          'Turning Ideas into\nPowerful Mobile Apps',
          style: AppTextStyles.aboutTitle,
        ),
        const SizedBox(height: 8),
        const Text(
          "I'm a BSc CSIT graduate and a passionate Flutter developer from Nepal. I enjoy creating clean, scalable and impactful applications that solve real-world problems.",
          style: AppTextStyles.aboutBody,
        ),
        const SizedBox(height: 12),
        TextButton.icon(
          onPressed: onLearnMore,
          iconAlignment: IconAlignment.end,
          icon: const Icon(Icons.arrow_forward_rounded, size: 14),
          label: const Text('Learn More'),
          style: TextButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: AppColors.textOnPrimary,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
            textStyle: AppTextStyles.buttonSmall,
          ),
        ),
      ],
    );
  }
}

class _TechStack extends StatelessWidget {
  const _TechStack();

  @override
  Widget build(BuildContext context) {
    const technologies = [
      _Technology('Flutter', Icons.flutter_dash_rounded, AppColors.flutterBlue),
      _Technology('Dart', Icons.hexagon_rounded, AppColors.dartBlue),
      _Technology(
        'Firebase',
        Icons.local_fire_department,
        AppColors.firebaseAmber,
      ),
      _Technology('Supabase', Icons.bolt_rounded, AppColors.supabaseGreen),
      _Technology('BLoC', Icons.donut_large_rounded, AppColors.blocBlue),
      _Technology('Provider', Icons.circle_rounded, AppColors.providerBlue),
      _Technology('REST API', Icons.api_rounded, AppColors.apiBlue),
      _Technology('Git', Icons.merge_type_rounded, AppColors.gitCoral),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionBadge('Tech Stack'),
        const SizedBox(height: 10),
        LayoutBuilder(
          builder: (context, constraints) {
            final itemWidth = (constraints.maxWidth - 18) / 4;
            return Wrap(
              spacing: 6,
              runSpacing: 6,
              children: technologies
                  .map(
                    (technology) => SizedBox(
                      width: itemWidth,
                      child: Container(
                        height: 67,
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppColors.textPrimary.withValues(
                              alpha: 0.035,
                            ),
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              technology.icon,
                              size: 23,
                              color: technology.color,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              technology.name,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.technologyLabel,
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                  .toList(),
            );
          },
        ),
      ],
    );
  }
}

class _Technology {
  const _Technology(this.name, this.icon, this.color);

  final String name;
  final IconData icon;
  final Color color;
}

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({
    super.key,
    required this.sectionKey,
    required this.onOpenLink,
  });

  final GlobalKey sectionKey;
  final ValueChanged<ProjectLink> onOpenLink;

  @override
  Widget build(BuildContext context) {
    const projects = [
      _Project(
        title: 'HealthScale',
        subtitle: 'BMI calculator and health tracking application.',
        tags: ['Flutter', 'Dart'],
        kind: _PreviewKind.health,
      ),
      _Project(
        title: 'Nimbus Weather App',
        subtitle:
            'Weather forecasts with location services and multiple cities.',
        tags: ['Flutter', 'OpenWeather API'],
        kind: _PreviewKind.weather,
      ),
      _Project(
        title: 'Taskio',
        subtitle: 'Task management with Firebase authentication.',
        tags: ['Flutter', 'Firebase'],
        kind: _PreviewKind.tasks,
      ),
      _Project(
        title: 'Blog App',
        subtitle: 'Blogging application with Supabase backend.',
        tags: ['Flutter', 'Supabase'],
        kind: _PreviewKind.blog,
      ),
    ];
    return Container(
      key: sectionKey,
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        context.isMobile ? 20 : 34,
        20,
        context.isMobile ? 20 : 34,
        24,
      ),
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(color: AppColors.borderSubtle),
          bottom: BorderSide(color: AppColors.borderSubtle),
        ),
        color: AppColors.projectSectionTint,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _SectionBadge('My Projects'),
                    SizedBox(height: 8),
                    _AccentTitle(first: 'Featured ', accent: 'Projects'),
                    SizedBox(height: 4),
                    Text(
                      'Here are some of my recent projects. Feel free to explore them!',
                      style: AppTextStyles.sectionDescription,
                    ),
                  ],
                ),
              ),
              if (!context.isMobile)
                OutlinedButton.icon(
                  onPressed: () => onOpenLink(
                    const ProjectLink(
                      title: 'GitHub projects',
                      url: 'https://github.com/bjnepali7',
                    ),
                  ),
                  iconAlignment: IconAlignment.end,
                  icon: const Icon(Icons.arrow_forward_rounded, size: 14),
                  label: const Text('View All Projects'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.textPrimary,
                    side: const BorderSide(color: AppColors.primary),
                    textStyle: AppTextStyles.buttonSmall,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth > 680
                  ? 4
                  : constraints.maxWidth > 430
                  ? 2
                  : 1;
              final width =
                  (constraints.maxWidth - (columns - 1) * 14) / columns;
              return Wrap(
                spacing: 14,
                runSpacing: 14,
                children: projects
                    .map(
                      (project) => SizedBox(
                        width: width,
                        child: _ProjectCard(
                          project: project,
                          onOpenLink: onOpenLink,
                        ),
                      ),
                    )
                    .toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({required this.project, required this.onOpenLink});

  final _Project project;
  final ValueChanged<ProjectLink> onOpenLink;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.borderCard),
        borderRadius: BorderRadius.circular(13),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _ProjectPreview(kind: project.kind),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  project.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.projectTitle,
                ),
                const SizedBox(height: 4),
                Text(
                  project.subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.projectDescription,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 4,
                  runSpacing: 4,
                  children: project.tags
                      .map(
                        (tag) => Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.23),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(tag, style: AppTextStyles.projectTag),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  alignment: WrapAlignment.spaceBetween,
                  children: [
                    _ProjectAction(
                      icon: Icons.code_rounded,
                      label: 'Source',
                      onTap: () => onOpenLink(
                        ProjectLink(
                          title: project.title,
                          url: 'https://github.com/bjnepali7',
                        ),
                      ),
                    ),
                    _ProjectAction(
                      icon: Icons.open_in_new_rounded,
                      label: 'Live Demo',
                      onTap: () => onOpenLink(
                        ProjectLink(
                          title: '${project.title} live demo',
                          url: 'https://github.com/bjnepali7',
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProjectPreview extends StatelessWidget {
  const _ProjectPreview({required this.kind});

  final _PreviewKind kind;

  @override
  Widget build(BuildContext context) {
    final gradient = switch (kind) {
      _PreviewKind.health => const [
        AppColors.healthGradientStart,
        AppColors.healthGradientEnd,
      ],
      _PreviewKind.weather => const [
        AppColors.weatherGradientStart,
        AppColors.weatherGradientEnd,
      ],
      _PreviewKind.tasks => const [
        AppColors.tasksGradientStart,
        AppColors.tasksGradientEnd,
      ],
      _PreviewKind.blog => const [
        AppColors.blogGradientStart,
        AppColors.blogGradientEnd,
      ],
    };
    final title = switch (kind) {
      _PreviewKind.health => 'BMI Calculator',
      _PreviewKind.weather => '28° C',
      _PreviewKind.tasks => 'My Tasks',
      _PreviewKind.blog => 'My Blog',
    };
    final icon = switch (kind) {
      _PreviewKind.health => Icons.monitor_heart_outlined,
      _PreviewKind.weather => Icons.cloud_rounded,
      _PreviewKind.tasks => Icons.check_circle_outline_rounded,
      _PreviewKind.blog => Icons.landscape_rounded,
    };
    return Container(
      height: 104,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: gradient,
        ),
      ),
      child: Center(
        child: Container(
          width: 90,
          height: 90,
          padding: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            color: AppColors.surfaceProject,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.black87, width: 3),
            boxShadow: const [
              BoxShadow(
                color: AppColors.black38,
                blurRadius: 14,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              Container(
                width: 20,
                height: 3,
                decoration: BoxDecoration(
                  color: AppColors.black38,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const SizedBox(height: 5),
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.projectPreviewTitle,
              ),
              const SizedBox(height: 5),
              Icon(icon, size: 20, color: AppColors.primary),
              const SizedBox(height: 3),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.surfaceProjectLine,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              const SizedBox(height: 3),
              Container(
                width: 30,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.surfaceProjectLineLight,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum _PreviewKind { health, weather, tasks, blog }

class _Project {
  const _Project({
    required this.title,
    required this.subtitle,
    required this.tags,
    required this.kind,
  });

  final String title;
  final String subtitle;
  final List<String> tags;
  final _PreviewKind kind;
}

class ProjectLink {
  const ProjectLink({required this.title, required this.url});

  final String title;
  final String url;
}

class _ProjectAction extends StatelessWidget {
  const _ProjectAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
        child: Row(
          children: [
            Icon(icon, size: 13, color: AppColors.primaryLight),
            const SizedBox(width: 4),
            Text(label, style: AppTextStyles.projectAction),
          ],
        ),
      ),
    );
  }
}

class JourneyAndSkills extends StatelessWidget {
  const JourneyAndSkills({super.key, required this.sectionKey});

  final GlobalKey sectionKey;

  @override
  Widget build(BuildContext context) {
    final isWide = context.width >= 700;
    return Padding(
      key: sectionKey,
      padding: EdgeInsets.all(context.isMobile ? 22 : 34),
      child: isWide
          ? const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _Journey()),
                SizedBox(width: 34),
                Expanded(child: _Skills()),
              ],
            )
          : const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [_Journey(), SizedBox(height: 28), _Skills()],
            ),
    );
  }
}

class _Journey extends StatelessWidget {
  const _Journey();

  @override
  Widget build(BuildContext context) {
    const history = [
      ('BSc CSIT (Completed)', 'Tribhuvan University, Nepal', '2026'),
      (
        'Flutter Developer (Learning & Building)',
        'Building projects and improving skills',
        '2024 – Present',
      ),
      ('IT Student', 'Exploring the world of technology', '2022 – 2026'),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionBadge('Experience & Education'),
        const SizedBox(height: 8),
        const Text('My Journey', style: AppTextStyles.timelineTitle),
        const SizedBox(height: 12),
        ...history.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 9),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 4, right: 10),
                  child: Icon(
                    Icons.circle,
                    size: 8,
                    color: AppColors.primaryLight,
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.$1, style: AppTextStyles.timelineEntry),
                      Text(item.$2, style: AppTextStyles.timelineDescription),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Text(item.$3, style: AppTextStyles.timelineDate),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _Skills extends StatelessWidget {
  const _Skills();

  @override
  Widget build(BuildContext context) {
    const skills = [
      ('Flutter', 0.95),
      ('Dart', 0.90),
      ('Firebase / Supabase', 0.85),
      ('State Management', 0.90),
      ('REST APIs', 0.80),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionBadge('My Skills'),
        const SizedBox(height: 8),
        const Text('Skills & Technologies', style: AppTextStyles.timelineTitle),
        const SizedBox(height: 13),
        ...skills.map(
          (skill) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              children: [
                SizedBox(
                  width: 125,
                  child: Text(skill.$1, style: AppTextStyles.skillLabel),
                ),
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: skill.$2,
                      minHeight: 5,
                      backgroundColor: AppColors.surfaceLight,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                SizedBox(
                  width: 31,
                  child: Text(
                    '${(skill.$2 * 100).round()}%',
                    textAlign: TextAlign.right,
                    style: AppTextStyles.skillValue,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class ContactSection extends StatelessWidget {
  const ContactSection({
    super.key,
    required this.sectionKey,
    required this.onOpenLink,
  });

  final GlobalKey sectionKey;
  final ValueChanged<ProjectLink> onOpenLink;

  @override
  Widget build(BuildContext context) {
    final isWide = context.width >= 760;
    return Container(
      key: sectionKey,
      width: double.infinity,
      padding: EdgeInsets.all(context.isMobile ? 22 : 34),
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(color: AppColors.contactBorder),
          bottom: BorderSide(color: AppColors.contactBorder),
        ),
        gradient: LinearGradient(
          colors: [
            AppColors.contactGradientStart,
            AppColors.contactGradientEnd,
          ],
        ),
      ),
      child: isWide
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(child: _ContactCopy(onOpenLink: onOpenLink)),
                const SizedBox(width: 34),
                Expanded(child: _ContactForm(onOpenLink: onOpenLink)),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _ContactCopy(onOpenLink: onOpenLink),
                const SizedBox(height: 22),
                _ContactForm(onOpenLink: onOpenLink),
              ],
            ),
    );
  }
}

class _ContactCopy extends StatelessWidget {
  const _ContactCopy({required this.onOpenLink});

  final ValueChanged<ProjectLink> onOpenLink;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionBadge('Get In Touch'),
        const SizedBox(height: 8),
        const Text("Let's Work Together", style: AppTextStyles.contactTitle),
        const SizedBox(height: 6),
        const Text(
          'Have a project in mind or just want to say hi?\nFeel free to reach out!',
          style: AppTextStyles.contactBody,
        ),
        const SizedBox(height: 15),
        Wrap(
          spacing: 15,
          runSpacing: 8,
          children: [
            _ContactLink(
              icon: Icons.mail_outline_rounded,
              label: 'bijnepali7@gmail.com',
              onTap: () => onOpenLink(
                const ProjectLink(
                  title: 'email',
                  url: 'mailto:bijnepali7@gmail.com',
                ),
              ),
            ),
            _ContactLink(
              icon: Icons.code_rounded,
              label: 'github.com/bjnepali7',
              onTap: () => onOpenLink(
                const ProjectLink(
                  title: 'GitHub profile',
                  url: 'https://github.com/bjnepali7',
                ),
              ),
            ),
            const _ContactLink(
              icon: Icons.work_outline_rounded,
              label: 'LinkedIn',
            ),
          ],
        ),
      ],
    );
  }
}

class _ContactLink extends StatelessWidget {
  const _ContactLink({required this.icon, required this.label, this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: AppColors.primaryLight),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.contactLink,
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactForm extends StatefulWidget {
  const _ContactForm({required this.onOpenLink});

  final ValueChanged<ProjectLink> onOpenLink;

  @override
  State<_ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends State<_ContactForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    if (!_formKey.currentState!.validate()) return;
    final subject = Uri.encodeComponent(
      'Portfolio message from ${_nameController.text}',
    );
    final body = Uri.encodeComponent(
      '${_messageController.text}\n\nReply to: ${_emailController.text}',
    );
    widget.onOpenLink(
      ProjectLink(
        title: 'email message',
        url: 'mailto:bijnepali7@gmail.com?subject=$subject&body=$body',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final nameField = _FormField(
      controller: _nameController,
      hint: 'Your Name',
      validator: (value) =>
          value == null || value.trim().isEmpty ? 'Enter your name' : null,
    );
    final emailField = _FormField(
      controller: _emailController,
      hint: 'Your Email',
      keyboardType: TextInputType.emailAddress,
      validator: (value) =>
          value == null || !RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(value)
          ? 'Enter a valid email'
          : null,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final identityFields = constraints.maxWidth < 440
            ? Column(
                children: [nameField, const SizedBox(height: 9), emailField],
              )
            : Row(
                children: [
                  Expanded(child: nameField),
                  const SizedBox(width: 10),
                  Expanded(child: emailField),
                ],
              );
        return Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.formSurface,
            border: Border.all(color: AppColors.borderPanel),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                identityFields,
                const SizedBox(height: 9),
                _FormField(
                  controller: _messageController,
                  hint: 'Your Message',
                  maxLines: 3,
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'Enter a message'
                      : null,
                ),
                const SizedBox(height: 10),
                FilledButton.icon(
                  onPressed: _sendMessage,
                  icon: const Icon(Icons.send_rounded, size: 14),
                  label: const Text('Send Message'),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.textOnPrimary,
                    textStyle: AppTextStyles.buttonSmall,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _FormField extends StatelessWidget {
  const _FormField({
    required this.controller,
    required this.hint,
    this.maxLines = 1,
    this.keyboardType,
    this.validator,
  });

  final TextEditingController controller;
  final String hint;
  final int maxLines;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      validator: validator,
      style: AppTextStyles.formInput,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: AppTextStyles.formHint,
        filled: true,
        fillColor: AppColors.surfaceLight,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 11,
          vertical: 10,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        errorStyle: AppTextStyles.formError,
      ),
    );
  }
}

class PortfolioFooter extends StatelessWidget {
  const PortfolioFooter({
    super.key,
    required this.onOpenLink,
    required this.onBackToTop,
  });

  final ValueChanged<ProjectLink> onOpenLink;
  final VoidCallback onBackToTop;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: context.isMobile ? 20 : 34,
        vertical: 15,
      ),
      child: Row(
        children: [
          const Icon(Icons.code_rounded, size: 19, color: AppColors.primary),
          const SizedBox(width: 7),
          Text(
            context.width < 340 ? 'Bijay' : 'Bijay Nepali',
            style: AppTextStyles.footerName,
          ),
          if (context.width >= 440) ...[
            const SizedBox(width: 8),
            const Text(
              '| Flutter Developer',
              style: AppTextStyles.footerDescription,
            ),
          ],
          const Spacer(),
          if (context.width >= 900)
            const Text(
              '© 2026 Bijay Nepali. All rights reserved.',
              style: AppTextStyles.footerDescription,
            ),
          const Spacer(),
          if (context.width >= 440)
            IconButton(
              tooltip: 'Open GitHub profile',
              onPressed: () => onOpenLink(
                const ProjectLink(
                  title: 'GitHub profile',
                  url: 'https://github.com/bjnepali7',
                ),
              ),
              icon: const Icon(Icons.code_rounded, size: 16),
              color: AppColors.textPrimary,
            ),
          IconButton(
            tooltip: 'Back to top',
            onPressed: onBackToTop,
            icon: const Icon(Icons.arrow_upward_rounded, size: 16),
            color: AppColors.textPrimary,
            style: IconButton.styleFrom(
              backgroundColor: AppColors.surfaceLight,
              shape: const CircleBorder(),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionBadge extends StatelessWidget {
  const _SectionBadge(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(label, style: AppTextStyles.sectionBadge),
    );
  }
}

class _AccentTitle extends StatelessWidget {
  const _AccentTitle({required this.first, required this.accent});

  final String first;
  final String accent;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        style: AppTextStyles.sectionTitle,
        children: [
          TextSpan(text: first),
          TextSpan(text: accent, style: AppTextStyles.heroTitleAccent),
        ],
      ),
    );
  }
}

final _panelDecoration = BoxDecoration(
  color: AppColors.surface,
  borderRadius: BorderRadius.circular(18),
  border: Border.all(color: AppColors.borderPanelStrong),
  boxShadow: const [
    BoxShadow(color: AppColors.panelShadow, blurRadius: 30, spreadRadius: 4),
  ],
);

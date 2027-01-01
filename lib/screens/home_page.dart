import 'dart:async';

import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_app/styles/app_colors.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:portfolio_app/widgets/portfolio_widgets.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, this.internetCheck, this.internetStatusChanges});

  final Future<bool> Function()? internetCheck;
  final Stream<InternetStatus> Function()? internetStatusChanges;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _homeKey = GlobalKey();
  final _aboutKey = GlobalKey();
  final _projectsKey = GlobalKey();
  final _skillsKey = GlobalKey();
  final _contactKey = GlobalKey();
  StreamSubscription<InternetStatus>? _connectionSubscription;
  _ConnectionState _connectionState = _ConnectionState.checking;
  ProjectLink? _failedLink;

  @override
  void initState() {
    super.initState();
    final connection = InternetConnection();
    _connectionSubscription =
        (widget.internetStatusChanges?.call() ?? connection.onStatusChange)
            .listen(
              _updateConnection,
              onError: (Object error) {
                if (mounted) {
                  setState(() => _connectionState = _ConnectionState.error);
                }
              },
            );
    _checkConnection();
  }

  @override
  void dispose() {
    _connectionSubscription?.cancel();
    super.dispose();
  }

  void _updateConnection(InternetStatus status) {
    if (!mounted) return;
    setState(() {
      _connectionState = status == InternetStatus.connected
          ? _ConnectionState.connected
          : _ConnectionState.offline;
    });
  }

  Future<void> _checkConnection() async {
    if (mounted) {
      setState(() => _connectionState = _ConnectionState.checking);
    }
    try {
      final connected =
          await (widget.internetCheck?.call() ??
              InternetConnection().hasInternetAccess);
      if (mounted) {
        setState(
          () => _connectionState = connected
              ? _ConnectionState.connected
              : _ConnectionState.offline,
        );
      }
    } catch (_) {
      if (mounted) {
        setState(() => _connectionState = _ConnectionState.error);
      }
    }
  }

  Future<void> _openLink(ProjectLink link) async {
    final uri = Uri.tryParse(link.url);
    if (uri == null ||
        !uri.hasScheme ||
        !{'https', 'http', 'mailto'}.contains(uri.scheme)) {
      setState(() => _failedLink = link);
      return;
    }

    try {
      final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!opened && mounted) {
        setState(() => _failedLink = link);
      }
    } catch (_) {
      if (mounted) {
        setState(() => _failedLink = link);
      }
    }
  }

  Future<void> _scrollTo(GlobalKey key) async {
    final target = key.currentContext;
    if (target == null) return;
    await Scrollable.ensureVisible(
      target,
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_connectionState != _ConnectionState.connected) {
      return ConnectionScreen(
        isChecking: _connectionState == _ConnectionState.checking,
        hasError: _connectionState == _ConnectionState.error,
        onRetry: _checkConnection,
      );
    }

    if (_failedLink case final link?) {
      return ProjectLinkErrorScreen(
        link: link,
        onRetry: () {
          setState(() => _failedLink = null);
          _openLink(link);
        },
        onBack: () => setState(() => _failedLink = null),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.background,
              AppColors.backgroundShade,
              AppColors.surfaceHero,
              AppColors.background,
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1180),
                child: Column(
                  children: [
                    PortfolioNavigationBar(
                      onHome: () => _scrollTo(_homeKey),
                      onAbout: () => _scrollTo(_aboutKey),
                      onProjects: () => _scrollTo(_projectsKey),
                      onSkills: () => _scrollTo(_skillsKey),
                      onContact: () => _scrollTo(_contactKey),
                      onDownload: () => _openLink(
                        const ProjectLink(
                          title: 'Resume',
                          url: 'https://github.com/bjnepali7',
                        ),
                      ),
                    ),
                    PortfolioHeroSection(
                      sectionKey: _homeKey,
                      onProjects: () => _scrollTo(_projectsKey),
                      onOpenGitHub: () => _openLink(
                        const ProjectLink(
                          title: 'GitHub profile',
                          url: 'https://github.com/bjnepali7',
                        ),
                      ),
                    ),
                    AboutAndStack(
                      sectionKey: _aboutKey,
                      onLearnMore: () => _scrollTo(_contactKey),
                    ),
                    ProjectsSection(
                      sectionKey: _projectsKey,
                      onOpenLink: _openLink,
                    ),
                    JourneyAndSkills(sectionKey: _skillsKey),
                    ContactSection(
                      sectionKey: _contactKey,
                      onOpenLink: _openLink,
                    ),
                    PortfolioFooter(
                      onOpenLink: _openLink,
                      onBackToTop: () => _scrollTo(_homeKey),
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

enum _ConnectionState { checking, offline, connected, error }

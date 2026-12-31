import 'package:material_ui/material_ui.dart';
import 'package:portfolio_app/styles/app_text_styles.dart';

class MyAppBar extends StatelessWidget {
  const MyAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const AppLogo(),
        const Spacer(),
        const AppMenus(),
        const Spacer(),
        const ThemeToggle(),
      ],
    );
  }
}

class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text('Portfolio', style: AppTextStyles.brand);
  }
}

class AppMenus extends StatelessWidget {
  const AppMenus({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text('Home', style: AppTextStyles.navigation),
        Text('Projects', style: AppTextStyles.navigation),
        Text('About me', style: AppTextStyles.navigation),
      ],
    );
  }
}

class ThemeToggle extends StatelessWidget {
  const ThemeToggle({super.key});

  @override
  Widget build(BuildContext context) {
    return Switch(value: false, onChanged: (value) {});
  }
}

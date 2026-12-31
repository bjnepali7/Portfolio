import 'package:material_ui/material_ui.dart';
import 'package:portfolio_app/styles/app_colors.dart';

abstract final class AppTextStyles {
  static const errorTitle = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 24,
    fontWeight: FontWeight.w700,
  );
  static const centeredMessage = TextStyle(
    color: AppColors.textMuted,
    height: 1.5,
  );
  static const brand = TextStyle(
    color: AppColors.textPrimary,
    fontWeight: FontWeight.w700,
  );
  static const navigation = TextStyle(
    color: AppColors.textSecondary,
    fontSize: 13,
  );
  static const menuItem = TextStyle(color: AppColors.textPrimary);
  static const buttonSmall = TextStyle(fontSize: 11);

  static const heroBadge = TextStyle(
    color: AppColors.primaryLight,
    fontSize: 12,
  );
  static const heroTitle = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 43,
    fontWeight: FontWeight.w800,
    height: 1.1,
  );
  static const heroTitleAccent = TextStyle(color: AppColors.primary);
  static const heroBody = TextStyle(
    color: AppColors.textMuted,
    height: 1.55,
    fontSize: 14,
  );
  static const floatingNote = TextStyle(
    color: AppColors.primaryLight,
    fontSize: 16,
    fontStyle: FontStyle.italic,
    fontWeight: FontWeight.w700,
    height: 1.35,
  );

  static const aboutTitle = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 22,
    height: 1.12,
    fontWeight: FontWeight.w700,
  );
  static const aboutBody = TextStyle(
    color: AppColors.textMuted,
    fontSize: 12,
    height: 1.45,
  );
  static const sectionDescription = TextStyle(
    color: AppColors.textMuted,
    fontSize: 12,
  );
  static const technologyLabel = TextStyle(
    color: AppColors.textSecondary,
    fontSize: 9,
  );

  static const projectTitle = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 13,
    fontWeight: FontWeight.w700,
  );
  static const projectDescription = TextStyle(
    color: AppColors.textMuted,
    fontSize: 10,
    height: 1.35,
  );
  static const projectTag = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 8,
  );
  static const projectPreviewTitle = TextStyle(
    color: AppColors.surfaceProjectTitle,
    fontSize: 8,
    fontWeight: FontWeight.w700,
  );
  static const projectAction = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 9,
  );

  static const timelineTitle = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 19,
    fontWeight: FontWeight.w700,
  );
  static const timelineEntry = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 11,
    fontWeight: FontWeight.w600,
  );
  static const timelineDescription = TextStyle(
    color: AppColors.textMuted,
    fontSize: 10,
  );
  static const timelineDate = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 10,
  );
  static const skillLabel = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 10,
  );
  static const skillValue = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 9,
  );

  static const contactTitle = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 24,
    fontWeight: FontWeight.w800,
  );
  static const contactBody = TextStyle(
    color: AppColors.textMuted,
    fontSize: 12,
    height: 1.5,
  );
  static const contactLink = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 10,
  );
  static const formInput = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 11,
  );
  static const formHint = TextStyle(color: AppColors.textMuted, fontSize: 10);
  static const formError = TextStyle(fontSize: 9);

  static const footerName = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 10,
  );
  static const footerDescription = TextStyle(
    color: AppColors.textMuted,
    fontSize: 9,
  );
  static const sectionBadge = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 10,
    fontWeight: FontWeight.w600,
  );
  static const sectionTitle = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 23,
    fontWeight: FontWeight.w800,
  );
}

import '../../l10n/app_localizations.dart';

String getTimeBasedGreeting(AppLocalizations l10n) {
  final hour = DateTime.now().hour;

  if (hour >= 5 && hour < 12) {
    return l10n.goodMorning;
  } else if (hour >= 12 && hour < 17) {
    return l10n.goodAfternoon;
  } else if (hour >= 17 && hour < 21) {
    return l10n.goodEvening;
  } else {
    return l10n.goodNight;
  }
}

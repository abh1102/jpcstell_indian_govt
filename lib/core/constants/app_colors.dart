import 'package:flutter/material.dart';

/// Central color palette for the JPC Steel app.
///
/// Every hardcoded `Color(0xFF…)` in the project should reference
/// one of these constants so the palette can be changed in one place.
abstract final class AppColors {
  // ═══════════════════════════════════════════════════════════════
  // PRIMARY
  // ═══════════════════════════════════════════════════════════════

  /// Main brand blue – buttons, links, focused borders, active states.
  static const Color primary = Color(0xFF0645C2);

  /// Secondary blue – AppBars, headers.
  static const Color primaryDark = Color(0xFF064E8C);

  /// Bright accent blue – tickets, support highlights.
  static const Color accentBlue = Color(0xFF0D5CFF);

  /// Report section blue.
  static const Color reportBlue = Color(0xFF073B82);

  /// Disabled state for primary buttons.
  static const Color primaryDisabled = Color(0xFF6D91D8);

  /// Unread notification dot.
  static const Color unreadDot = Color(0xFF1556D8);

  // ═══════════════════════════════════════════════════════════════
  // BACKGROUNDS / SCAFFOLD
  // ═══════════════════════════════════════════════════════════════

  /// Light background used on login, signup, main, change password.
  static const Color bgLight = Color(0xFFF8FAFF);

  /// Slightly cooler background used on notifications, support, tickets, profile.
  static const Color bgLightCool = Color(0xFFF7F9FC);

  /// Report screen background.
  static const Color bgReport = Color(0xFFF6F8FC);

  /// Pure white.
  static const Color white = Colors.white;

  // ═══════════════════════════════════════════════════════════════
  // TEXT
  // ═══════════════════════════════════════════════════════════════

  /// Dark navy – headings, titles.
  static const Color textDark = Color(0xFF071A41);

  /// Dark text – body copy, labels.
  static const Color textBody = Color(0xFF17233C);

  /// Dark text variant (used interchangeably with textBody).
  static const Color textBodyAlt = Color(0xFF17233D);

  /// Dark card text.
  static const Color textCard = Color(0xFF252B33);

  /// Ticket field text.
  static const Color textTicket = Color(0xFF303840);

  /// Medium-dark text.
  static const Color textMedium = Color(0xFF33415C);

  /// Medium gray text – secondary body, icons.
  static const Color textSecondary = Color(0xFF4E555D);

  /// Medium gray – eye icons, suffix icons.
  static const Color iconMedium = Color(0xFF5B6475);

  /// Medium gray – input prefix icons.
  static const Color iconInput = Color(0xFF59667C);

  /// Light gray – hint text, placeholders.
  static const Color textHint = Color(0xFF70798A);

  /// Light gray – secondary hints.
  static const Color textLight = Color(0xFF7D858F);

  /// Light gray – dates, timestamps.
  static const Color textTimestamp = Color(0xFF8B929B);

  /// Light gray – disabled elements, chevrons.
  static const Color iconDisabled = Color(0xFF9AA3AE);

  // ═══════════════════════════════════════════════════════════════
  // BORDERS & DIVIDERS
  // ═══════════════════════════════════════════════════════════════

  /// Input field borders.
  static const Color borderInput = Color(0xFFE0E5EE);

  /// Card borders.
  static const Color borderCard = Color(0xFFE7EBF0);

  /// Divider lines.
  static const Color divider = Color(0xFFE5E9EF);

  /// Dropdown borders.
  static const Color borderDropdown = Color(0xFFDCE2EA);

  /// Login divider.
  static const Color dividerLogin = Color(0xFFE7EAF0);

  /// Support section border.
  static const Color borderSupport = Color(0xFFE6EAF0);

  /// Separator line.
  static const Color separator = Color(0xFFE9EDF2);

  // ═══════════════════════════════════════════════════════════════
  // SEMANTIC
  // ═══════════════════════════════════════════════════════════════

  /// Success green – dialogs, confirmations.
  static const Color success = Color(0xFF2E7D32);

  /// Success green variant – report download badges.
  static const Color successLight = Color(0xFF16A866);

  /// Green – priority, ticket status.
  static const Color green = Color(0xFF18A957);

  /// Ticket status green variant.
  static const Color ticketGreen = Color(0xFF19A65A);

  /// Error red.
  static const Color error = Color(0xFFE53935);

  /// Danger red – logout, destructive actions.
  static const Color danger = Color(0xFFFF3B30);

  /// Warning orange – medium priority.
  static const Color warning = Color(0xFFF28B20);

  /// Orange accent.
  static const Color orange = Color(0xFFFF9E1B);

  // ═══════════════════════════════════════════════════════════════
  // SURFACES / FILLS
  // ═══════════════════════════════════════════════════════════════

  /// Selected item background.
  static const Color surfaceSelected = Color(0xFFEAF1FF);

  /// Icon container background (lock icon, etc.).
  static const Color surfaceIcon = Color(0xFFE8EDF5);

  /// Notification unread background.
  static const Color surfaceUnread = Color(0xFFF1EDFF);

  /// Notification read background.
  static const Color surfaceRead = Color(0xFFF5F6F8);

  /// Success dialog background.
  static const Color surfaceSuccess = Color(0xFFE8F5E9);

  /// Report success badge background.
  static const Color surfaceSuccessBadge = Color(0xFFE5F8EF);

  /// Report failure badge background.
  static const Color surfaceErrorBadge = Color(0xFFFFE9E7);

  /// Input fill color.
  static const Color inputFill = Color(0xFFF7F9FC);

  // ═══════════════════════════════════════════════════════════════
  // MISCELLANEOUS
  // ═══════════════════════════════════════════════════════════════

  /// Bottom nav inactive icon.
  static const Color navInactive = Color(0xFF9A9A9A);

  /// Bottom nav active indicator.
  static const Color navActive = Color(0xFF19E68C);

  /// Social login button background.
  static const Color socialBg = Color(0xFFE8ECF3);

  /// Profile menu item icon.
  static const Color profileIcon = Color(0xFF4E6B91);

  /// "or continue with" text.
  static const Color textMuted = Color(0xFF27334A);

  /// Chatbot floating button.
  static const Color chatbot = Color(0xFF0A3A73);

  /// Progress bar track.
  static const Color progressTrack = Color(0xFFE2E7EF);

  /// Progress bar active.
  static const Color progressActive = Color(0xFF69A8FF);

  /// Report tab inactive text.
  static const Color tabInactive = Color(0xFF39414D);
}

class QuickAction {
  final String text;
  final String? reply; // leaf reply text
  final String? next;  // navigation to next node

  const QuickAction({
    required this.text,
    this.reply,
    this.next,
  });
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/config/api_config.dart';
import '../../../app/config/network/api_client.dart';
import '../model/ticket_model.dart';

class TicketChatScreen extends StatefulWidget {
  final TicketModel ticket;
  const TicketChatScreen({super.key, required this.ticket});

  @override
  State<TicketChatScreen> createState() => _TicketChatScreenState();
}

class _TicketChatScreenState extends State<TicketChatScreen> {
  final input = TextEditingController();
  List<Map<String, dynamic>> messages = [];
  bool loading = true;
  bool sending = false;
  String? error;

  String get endpoint =>
      '${ApiConfig.baseUrl}api/support/tickets/${widget.ticket.id}/';

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    if (widget.ticket.id == null) {
      setState(() {
        loading = false;
        error = 'Ticket ID is unavailable.';
      });
      return;
    }
    setState(() {
      loading = true;
      error = null;
    });
    try {
      final response = await ApiClient().dio.get(endpoint);
      final raw = response.data;
      final data = raw is Map ? (raw['data'] ?? raw) : null;
      final list = data is Map ? data['messages'] : null;
      if (!mounted) return;
      setState(() {
        messages = list is List
            ? list
                  .whereType<Map>()
                  .map((e) => Map<String, dynamic>.from(e))
                  .toList()
            : [];
      });
    } catch (_) {
      if (mounted) setState(() => error = 'Could not load the conversation.');
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  Future<void> send() async {
    final message = input.text.trim();
    if (message.isEmpty || sending || widget.ticket.id == null) return;
    setState(() => sending = true);
    try {
      final response = await ApiClient().dio.post(
        '${endpoint}reply/',
        data: {'message': message},
      );
      if (response.data is Map && response.data['success'] == false) {
        throw StateError('Reply rejected');
      }
      input.clear();
      if (mounted) await load();
    } catch (_) {
      if (mounted)
        setState(() => error = 'Could not send your message. Please retry.');
    } finally {
      if (mounted) setState(() => sending = false);
    }
  }

  @override
  void dispose() {
    input.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(widget.ticket.ticketId)),
    body: SafeArea(
      child: Column(
        children: [
          if (loading) const LinearProgressIndicator(),
          if (error != null)
            TextButton(onPressed: load, child: Text('$error Retry')),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(
                  widget.ticket.title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                if (widget.ticket.description.isNotEmpty)
                  Text(widget.ticket.description),
                for (final message in messages)
                  Card(
                    child: ListTile(
                      title: Text(message['message']?.toString() ?? ''),
                      subtitle: Text(
                        '${message['sender'] ?? ''}  ${message['timestamp'] ?? ''}',
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: input,
                    decoration: const InputDecoration(
                      hintText: 'Write a message',
                    ),
                  ),
                ),
                IconButton(
                  onPressed: sending ? null : send,
                  icon: const Icon(Icons.send),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

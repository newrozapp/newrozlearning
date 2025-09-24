// lib/messages_page.dart
import 'package:flutter/material.dart';
import 'api.dart';

class MessagesPage extends StatefulWidget {
  const MessagesPage({super.key});
  @override
  State<MessagesPage> createState() => _MessagesPageState();
}

class _MessagesPageState extends State<MessagesPage> {
  late Future<bool> _healthFuture;
  late Future<List<Map<String, dynamic>>> _messagesFuture;
  final TextEditingController _c = TextEditingController();

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload() {
    _healthFuture = Api.health();
    _messagesFuture = Api.getMessages();
  }

  Future<void> _onAdd() async {
    final text = _c.text.trim();
    if (text.isEmpty) return;
    await Api.addMessage(text);
    _c.clear();
    setState(_reload);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter + NestJS')),
      body: Column(
        children: [
          FutureBuilder<bool>(
            future: _healthFuture,
            builder: (context, snap) {
              final ok = snap.data == true;
              return Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                color: ok
                    ? Colors.green.withOpacity(.1)
                    : Colors.red.withOpacity(.1),
                child: Text(ok ? 'API Health: OK' : 'API Health: NOT OK'),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _c,
                    decoration: const InputDecoration(
                      hintText: 'اكتب رسالة لإضافتها إلى القاعدة…',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(onPressed: _onAdd, child: const Text('إضافة')),
              ],
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Map<String, dynamic>>>(
              future: _messagesFuture,
              builder: (context, snap) {
                if (snap.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                final data = snap.data ?? [];
                if (data.isEmpty) {
                  return const Center(child: Text('لا توجد رسائل بعد'));
                }
                return RefreshIndicator(
                  onRefresh: () async => setState(_reload),
                  child: ListView.separated(
                    itemCount: data.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (_, i) {
                      final m = data[i];
                      return ListTile(
                        title: Text(m['text']?.toString() ?? ''),
                        subtitle: Text('id: ${m['id']} • ${m['createdAt']}'),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

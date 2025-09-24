import 'package:flutter/material.dart';
import 'package:newrozlearning/i18n/strings.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tr(context, 'title.help', fallback: 'Help'))),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(tr(context, 'help.faq')),
      ),
    );
  }
}

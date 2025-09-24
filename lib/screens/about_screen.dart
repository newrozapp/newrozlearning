import 'package:flutter/material.dart';
import 'package:newrozlearning/i18n/strings.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(tr(context, 'title.about', fallback: 'About')),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('Newroz Learning'),
            SizedBox(height: 8),
            Text('Guhertoya ceribandinê ji bo fêrkirina kurdî (Kurmancî).'),
          ],
        ),
      ),
    );
  }
}

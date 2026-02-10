import 'package:flutter/material.dart';
import 'package:voyage_flow/features/translator/services/translator_service.dart';

class TranslatorPage extends StatefulWidget {
  const TranslatorPage({super.key});

  @override
  State<TranslatorPage> createState() => _TranslatorPageState();
}

class _TranslatorPageState extends State<TranslatorPage> {
  final _textController = TextEditingController();
  final _translatorService = TranslatorService();
  String _targetLang = 'zh-TW';

  final List<Map<String, String>> _languages = [
    {'code': 'zh-TW', 'name': '繁體中文'},
    {'code': 'en', 'name': 'English'},
    {'code': 'ja', 'name': '日本語'},
    {'code': 'ko', 'name': '한국어'},
    {'code': 'th', 'name': 'ภาษาไทย'},
    {'code': 'vi', 'name': 'Tiếng Việt'},
  ];

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('快速翻譯'),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '輸入要翻譯的文字',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _textController,
                      maxLines: 5,
                      decoration: const InputDecoration(
                        hintText: '請輸入文字...',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      initialValue: _targetLang,
                      decoration: const InputDecoration(
                        labelText: '目標語言',
                        border: OutlineInputBorder(),
                      ),
                      items: _languages.map((lang) {
                        return DropdownMenuItem(
                          value: lang['code'],
                          child: Text(lang['name']!),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() => _targetLang = value!);
                      },
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: () async {
                        await _translatorService.openGoogleTranslate(
                          text: _textController.text,
                          targetLang: _targetLang,
                        );
                      },
                      icon: const Icon(Icons.translate),
                      label: const Text('使用 Google 翻譯'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () async {
                await _translatorService.openGoogleTranslateApp();
              },
              icon: const Icon(Icons.launch),
              label: const Text('開啟 Google 翻譯 App'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:url_launcher/url_launcher.dart';

class TranslatorService {
  Future<void> openGoogleTranslate({String? text, String? targetLang}) async {
    String url = 'https://translate.google.com/';
    
    if (text != null && text.isNotEmpty) {
      final encodedText = Uri.encodeComponent(text);
      url += '?text=$encodedText';
      
      if (targetLang != null) {
        url += '&tl=$targetLang';
      }
    }
    
    final Uri uri = Uri.parse(url);
    
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch Google Translate');
    }
  }

  Future<void> openGoogleTranslateApp() async {
    // Try to open the Google Translate app
    final Uri appUri = Uri(scheme: 'googletranslate', host: '', path: '/');
    
    if (!await launchUrl(appUri, mode: LaunchMode.externalApplication)) {
      // Fallback to web version
      await openGoogleTranslate();
    }
  }
}

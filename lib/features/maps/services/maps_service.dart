import 'package:url_launcher/url_launcher.dart';

class MapsService {
  Future<void> openGoogleMaps({
    required double latitude,
    required double longitude,
    String? label,
  }) async {
    final Uri url = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude',
    );
    
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch Google Maps');
    }
  }

  Future<void> openGoogleMapsNavigation({
    required double latitude,
    required double longitude,
  }) async {
    final Uri url = Uri.parse(
      'google.navigation:q=$latitude,$longitude',
    );
    
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      // Fallback to web maps
      await openGoogleMaps(latitude: latitude, longitude: longitude);
    }
  }
}

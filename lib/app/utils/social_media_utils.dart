import 'dart:io';

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.enums.swagger.dart'
    as enums;

// Get FontAwesome icon for social media type
IconData faIconForType(enums.SocialMediaType type) {
  switch (type) {
    case enums.SocialMediaType.email:
      return FontAwesomeIcons.envelope;
    case enums.SocialMediaType.phone:
      return FontAwesomeIcons.phone;
    case enums.SocialMediaType.x:
      return FontAwesomeIcons.xTwitter;
    case enums.SocialMediaType.tiktok:
      return FontAwesomeIcons.tiktok;
    case enums.SocialMediaType.facebook:
      return FontAwesomeIcons.facebook;
    case enums.SocialMediaType.line:
      return FontAwesomeIcons.line;
    case enums.SocialMediaType.instagram:
      return FontAwesomeIcons.instagram;
    case enums.SocialMediaType.other:
    case enums.SocialMediaType.website:
    case enums.SocialMediaType.swaggerGeneratedUnknown:
      return FontAwesomeIcons.link;
  }
}

Future<void> openMap({
  required num? lat,
  required num? lng,
  String? label,
}) async {
  if (lat == null || lng == null) {
    return;
  }

  final encodedLabel = Uri.encodeComponent(label ?? 'Destination');

  // 1. Google Maps (Android)
  final googleMapsUri = Uri.parse(
    'geo:$lat,$lng?q=$lat,$lng($encodedLabel)',
  );

  // 2. Google Maps Universal (iOS/Android ถ้ามีติดตั้ง)
  final googleMapsUniversal = Uri.parse(
    'https://www.google.com/maps/search/?api=1&query=$lat,$lng',
  );

  // 3. Apple Maps (iOS fallback)
  final appleMapsUri = Uri.parse(
    'http://maps.apple.com/?ll=$lat,$lng&q=$encodedLabel',
  );

  if (Platform.isAndroid) {
    if (await canLaunchUrl(googleMapsUri)) {
      await launchUrl(googleMapsUri);
      return;
    }
  }

  if (await canLaunchUrl(googleMapsUniversal)) {
    await launchUrl(
      googleMapsUniversal,
      mode: LaunchMode.externalApplication,
    );
    return;
  }

  if (Platform.isIOS && await canLaunchUrl(appleMapsUri)) {
    await launchUrl(appleMapsUri);
    return;
  }

  throw 'Could not launch map';
}

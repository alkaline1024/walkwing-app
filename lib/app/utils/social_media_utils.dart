import 'dart:io';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.enums.swagger.dart'
    as enums;
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';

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
    case enums.SocialMediaType.swaggerGeneratedUnknown:
      return FontAwesomeIcons.link;
  }
}

// Open social media link according to its type
Future<void> openSocialMediaApp(SocialMedia media) async {
  final type = media.type;
  final raw = _normalize(media.url);

  switch (type) {
    case enums.SocialMediaType.email:
      {
        // back office: email
        final uri = Uri(scheme: 'mailto', path: raw);
        await _safeLaunch(uri, mode: LaunchMode.externalApplication);
        return;
      }

    case enums.SocialMediaType.phone:
      {
        // back office: +66812345678
        final uri = Uri(scheme: 'tel', path: raw);
        await _safeLaunch(uri, mode: LaunchMode.externalApplication);
        return;
      }

    case enums.SocialMediaType.line:
      {
        // back office: LINE ID (e.g. walkwing)
        final lineId = _stripAt(raw);
        await _openAppLink(
          appUrl: 'line://ti/p/~$lineId',
          webUrl: 'https://line.me/R/ti/p/~$lineId',
        );
        return;
      }

    case enums.SocialMediaType.facebook:
      {
        // back office: Page username or id (e.g. walkwing)
        final page = _stripAt(raw);
        await _openFacebook(page);
        return;
      }

    case enums.SocialMediaType.instagram:
      {
        // back office: username (e.g. walkwing)
        final username = _stripAt(raw);
        await _openInstagram(username);
        return;
      }

    case enums.SocialMediaType.x:
      {
        // back office: username (e.g. walkwing)
        final username = _stripAt(raw);
        await _openAppLink(
          appUrl: 'twitter://user?screen_name=$username',
          webUrl: 'https://x.com/$username',
        );
        return;
      }

    case enums.SocialMediaType.tiktok:
      {
        // back office: username (e.g. walkwing)
        final username = _stripAt(raw);
        await _openAppLink(
          // TikTok deep link not stable across versions, keep fallback always
          appUrl: 'snssdk1233://user/profile/$username',
          webUrl: 'https://www.tiktok.com/@$username',
        );
        return;
      }
    // ignore: no_default_cases
    default:
      {
        // fallback: try open as web
        final url = _ensureHttps(raw);
        await _safeLaunch(Uri.parse(url), mode: LaunchMode.externalApplication);
        return;
      }
  }
}

Future<bool> _safeLaunch(Uri uri, {required LaunchMode mode}) async {
  try {
    final ok = await canLaunchUrl(uri);
    if (!ok) return false;
    return await launchUrl(uri, mode: LaunchMode.externalApplication);
  } catch (e) {
    // silently fail
    print('Failed to launch URL: $uri, error: $e');
    return false;
  }
}

/// Open deep link first, fallback to web
Future<void> _openAppLink({
  required String appUrl,
  required String webUrl,
}) async {
  final appUri = Uri.parse(appUrl);
  final webUri = Uri.parse(webUrl);
  final opened =
      await _safeLaunch(appUri, mode: LaunchMode.externalApplication);
  if (!opened) {
    await _safeLaunch(webUri, mode: LaunchMode.externalApplication);
  }
}

String _normalize(String v) => v.trim();

String _stripAt(String v) => v.startsWith('@') ? v.substring(1) : v;

bool _isHttpUrl(String v) =>
    v.startsWith('http://') || v.startsWith('https://');

String _ensureHttps(String v) {
  if (_isHttpUrl(v)) return v;
  return 'https://$v';
}

Future<void> _openInstagram(String username) async {
  final u = username.replaceAll('@', '').trim();

  if (Platform.isAndroid) {
    await _openAppLink(
      appUrl:
          'intent://instagram.com/_u/$u#Intent;package=com.instagram.android;scheme=https;end',
      webUrl: 'https://www.instagram.com/$u/',
    );
  } else {
    await _openAppLink(
      appUrl: 'instagram://user?username=$u',
      webUrl: 'https://www.instagram.com/$u/',
    );
  }
}

Future<void> _openFacebook(String pageNameOrId) async {
  final v = pageNameOrId.trim();

  if (Platform.isAndroid) {
    await _openAppLink(
      appUrl:
          'intent://facebook.com/$v#Intent;package=com.facebook.katana;scheme=https;end',
      webUrl: 'https://www.facebook.com/$v',
    );
  } else {
    await _openAppLink(
      appUrl: 'fb://profile/$v',
      webUrl: 'https://www.facebook.com/$v',
    );
  }
}

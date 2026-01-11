import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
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

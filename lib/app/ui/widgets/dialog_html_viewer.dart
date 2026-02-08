import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
Future<void> showHtmlDialog(
  BuildContext context, {
  required String title,
  required String htmlContent,
  Map<String, Style>? customStyle,
}) async {
  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) => Theme(
      data: ThemeData.light(),
      child: _HtmlViewerContent(
        title: title,
        htmlContent: htmlContent,
        customStyle: customStyle,
      ),
    ),
  );
}

class _HtmlViewerContent extends StatelessWidget {
  const _HtmlViewerContent({
    required this.title,
    required this.htmlContent,
    this.customStyle,
  });

  final String title;
  final String htmlContent;
  final Map<String, Style>? customStyle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) {
        return Column(
          children: [
            // Handle bar
            Padding(
              padding: const EdgeInsets.only(top: 12, bottom: 4),
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: theme.colorScheme.onSurfaceVariant.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),

            // Title & close button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
            ),

            const Divider(height: 1),

            // Content
            Expanded(
              child: htmlContent.isEmpty
                  ? Center(
                      child: Text(
                        'No content available',
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    )
                  : SingleChildScrollView(
                      controller: scrollController,
                      padding: const EdgeInsets.all(16),
                      child: Html(
                        data: htmlContent,
                        style: customStyle ??
                            {
                              'body': Style(
                                color: theme.colorScheme.onSurface,
                                margin: Margins.zero,
                                padding: HtmlPaddings.all(8),
                                fontSize: FontSize(16),
                                lineHeight: const LineHeight(1.5),
                              ),
                            },
                      ),
                    ),
            ),
          ],
        );
      },
    );
  }
}

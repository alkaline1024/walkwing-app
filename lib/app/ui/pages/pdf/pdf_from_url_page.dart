import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pdfx/pdfx.dart';
import 'package:walkwing/app/controllers/pdf_from_url_controller.dart';
import 'package:walkwing/l10n/l10n.dart';

class PdfFromUrlPage extends GetView<PdfFromUrlController> {
  const PdfFromUrlPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(
          () => Text(
            controller.pdfTitle.value.isNotEmpty
                ? controller.pdfTitle.value
                : 'PDF',
          ),
        ),
        actions: [
          Obx(
            () => IconButton(
              icon: controller.isSaving.value
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.download),
              onPressed:
                  controller.pdfController.value != null &&
                          !controller.isSaving.value
                      ? () => _savePdf(context)
                      : null,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              final url = controller.pdfUrl.value;
              if (url.isNotEmpty) controller.loadPdf(url: url);
            },
          ),
        ],
      ),
      body: Obx(() {
        final isLoading = controller.isLoading.value;
        final msg = controller.progressText.value;
        final error = controller.errorMessage.value;
        final pdfCtrl = controller.pdfController.value;

        if (isLoading) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircularProgressIndicator(),
                const SizedBox(height: 12),
                Text(msg.isEmpty ? "Loading..." : msg),
              ],
            ),
          );
        }

        if (error.isNotEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                error,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.red),
              ),
            ),
          );
        }

        if (pdfCtrl == null) {
          return const Center(child: Text("No PDF"));
        }

        return PdfViewPinch(
          controller: pdfCtrl,
          onDocumentLoaded: (doc) {
            debugPrint("PDF loaded: ${doc.pagesCount} pages");
          },
          onDocumentError: (err) {
            debugPrint("PDF error: $err");
          },
        );
      }),
    );
  }

  Future<void> _savePdf(BuildContext context) async {
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    try {
      final filePath = await controller.savePdfToDevice();
      messenger.showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.check_circle, color: Colors.white),
              const SizedBox(width: 8),
              Text(l10n.fileSavedSuccessfully),
            ],
          ),
          backgroundColor: const Color(0xFF01DF71),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 3),
        ),
      );
      debugPrint('PDF saved to: $filePath');
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.error_outline, color: Colors.white),
              const SizedBox(width: 8),
              Text(l10n.failedToSaveFile),
            ],
          ),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 3),
        ),
      );
      debugPrint('Failed to save PDF: $e');
    }
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pdfx/pdfx.dart';
import 'package:walkwing/app/controllers/pdf_from_url_controller.dart';

class PdfFromUrlPage extends GetView<PdfFromUrlController> {
  const PdfFromUrlPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("PDF"),
        actions: [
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
}

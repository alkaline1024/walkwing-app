import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:pdfx/pdfx.dart';

class PdfFromUrlController extends GetxController {
  final isLoading = false.obs;
  final isSaving = false.obs;
  final progressText = "".obs; // http ไม่มี progress จริง เลยทำเป็นข้อความเฉยๆ
  final errorMessage = "".obs;

  final pdfUrl = "".obs;
  final pdfTitle = "".obs;
  final pdfController = Rxn<PdfControllerPinch>();

  Uint8List? _pdfBytes;

  bool get hasPdfBytes => _pdfBytes != null;

  @override
  void onInit() {
    super.onInit();

    final args = Get.arguments;
    String? url;

    if (args is String) {
      url = args;
    } else if (args is Map) {
      url = args['url'] as String?;
      pdfTitle.value = (args['title'] as String?) ?? '';
    }

    if (url == null || url.isEmpty) {
      errorMessage.value = "Missing PDF url";
      return;
    }

    loadPdf(url: url);
  }

  Future<void> loadPdf({required String url}) async {
    pdfUrl.value = url;

    isLoading.value = true;
    progressText.value = "Downloading...";
    errorMessage.value = "";

    // clear old controller
    pdfController.value?.dispose();
    pdfController.value = null;

    try {
      final bytes = await _downloadPdfBytes(url: url);
      _pdfBytes = bytes;

      // validate signature
      final head = utf8.decode(bytes.take(10).toList(), allowMalformed: true);
      if (!head.startsWith("%PDF")) {
        final preview =
            utf8.decode(bytes.take(200).toList(), allowMalformed: true);
        throw Exception("Response is not PDF.\nHEAD=$head\nPREVIEW=\n$preview");
      }

      progressText.value = "Opening...";

      pdfController.value = PdfControllerPinch(
        document: PdfDocument.openData(bytes),
      );

      isLoading.value = false;
      progressText.value = "";
    } catch (e) {
      isLoading.value = false;
      progressText.value = "";
      errorMessage.value = e.toString();
    }
  }

  Future<Uint8List> _downloadPdfBytes({
    required String url,
    String? token,
  }) async {
    final res = await http.get(
      Uri.parse(url),
      headers: {
        "Accept": "application/pdf",
        if (token != null) "Authorization": "Bearer $token",
      },
    );

    print("PDF STATUS: ${res.statusCode}");
    print("PDF CONTENT-TYPE: ${res.headers['content-type']}");
    print("PDF LEN: ${res.bodyBytes.length}");

    if (res.statusCode != 200) {
      final msg = utf8.decode(res.bodyBytes, allowMalformed: true);
      throw Exception("HTTP ${res.statusCode}\n$msg");
    }

    if (res.bodyBytes.isEmpty) {
      throw Exception("Empty PDF response");
    }

    return res.bodyBytes;
  }

  static const _fileSaverChannel = MethodChannel('co.walkwing/file_saver');

  Future<String> savePdfToDevice() async {
    final bytes = _pdfBytes;
    if (bytes == null) throw Exception("No PDF data to save");

    isSaving.value = true;
    try {
      final baseName = pdfTitle.value.isNotEmpty
          ? pdfTitle.value.replaceAll(RegExp(r'[\\/:*?"<>|]'), '_')
          : 'catalog';
      final fileName = '${baseName}.pdf';

      if (Platform.isAndroid) {
        final result = await _fileSaverChannel.invokeMethod<String>(
          'saveToDownloads',
          {
            'bytes': bytes,
            'fileName': fileName,
            'mimeType': 'application/pdf',
          },
        );
        return result ?? fileName;
      }

      // iOS fallback
      final dir = await getApplicationDocumentsDirectory();
      final file = File('${dir.path}/$fileName');
      await file.writeAsBytes(bytes);
      return file.path;
    } finally {
      isSaving.value = false;
    }
  }

  @override
  void onClose() {
    pdfController.value?.dispose();
    super.onClose();
  }
}

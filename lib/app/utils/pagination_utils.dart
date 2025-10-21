import 'package:chopper/chopper.dart' as chopper;
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/result.dart';

/// Utility class for handling paginated API calls
class PaginationUtils {
  /// Fetches all pages from a paginated API endpoint
  static Future<Result<List<T>>> fetchAllPages<T>({
    required Future<chopper.Response> Function(int page, int size) fetchPage,
    required List<T> Function(chopper.Response response) extractItems,
    int pageSize = 50,
    int maxPages = 100,
  }) async {
    final allItems = <T>[];
    var currentPage = 1;
    var totalPages = 1;

    while (currentPage <= totalPages && currentPage <= maxPages) {
      final response = await fetchPage(currentPage, pageSize);

      if (!response.isSuccessful) {
        // Handle 404 errors gracefully - no data found
        if (response.statusCode == 404) {
          // Return empty list for 404 (no data found)
          return const Result.ok([]);
        }
        return Result.error(Exception('API call failed on page $currentPage'));
      }

      final items = extractItems(response);
      allItems.addAll(items);

      // Extract pagination info directly from response
      final paginationInfo = _extractPaginationInfo(response);
      totalPages = paginationInfo.pages;
      currentPage++;

      // Stop if we got fewer items than pageSize (last page)
      if (items.length < pageSize) {
        break;
      }
    }

    return Result.ok(allItems);
  }

  /// Extracts pagination info from response with sensible defaults
  static PaginationInfo _extractPaginationInfo(chopper.Response response) {
    final body = response.body;

    // Handle different response body types
    if (body is Map<String, dynamic>) {
      return PaginationInfo(
        items: body['items'] as List<dynamic>? ?? [],
        total: body['total'] as int? ?? 0,
        page: body['page'] as int? ?? 1,
        size: body['size'] as int? ?? 50,
        pages: body['pages'] as int? ?? 1,
      );
    }

    // Handle typed response objects (like CustomizedPageStepTransaction)
    if (body != null && body is CustomizedPageStepTransaction) {
      try {
        return PaginationInfo(
          items: (body.items as List<dynamic>?) ?? [],
          total: (body.total as int?) ?? 0,
          page: (body.page as int?) ?? 1,
          size: (body.size as int?) ?? 50,
          pages: (body.pages as int?) ?? 1,
        );
      } catch (e) {
        // Fallback to defaults if property access fails
      }
    }

    // Default values if extraction fails
    return const PaginationInfo();
  }
}

/// Pagination information extracted from API response
class PaginationInfo {
  const PaginationInfo({
    this.items = const [],
    this.total = 0,
    this.page = 1,
    this.size = 50,
    this.pages = 1,
  });

  final List<dynamic> items;
  final int total;
  final int page;
  final int size;
  final int pages;
}

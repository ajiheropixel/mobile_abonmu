import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:abonmu_app/utils/constants.dart';
import 'package:abonmu_app/models/production_model.dart';
import 'package:abonmu_app/models/sale_model.dart';
import 'package:abonmu_app/models/report_model.dart';

class ApiService {
  final http.Client client;

  ApiService({http.Client? client}) : client = client ?? http.Client();

  Future<Map<String, dynamic>> _request(
    String endpoint, {
    String method = 'GET',
    Map<String, dynamic>? body,
  }) async {
    final url = Uri.parse('${ApiConstants.baseUrl}$endpoint');

    try {
      http.Response response;

      if (method == 'GET') {
        response = await client.get(url).timeout(
              const Duration(seconds: ApiConstants.connectionTimeout),
            );
      } else {
        response = await client
            .post(
              url,
              headers: {'Content-Type': 'application/json'},
              body: jsonEncode(body),
            )
            .timeout(
              const Duration(seconds: ApiConstants.connectionTimeout),
            );
      }

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['success'] == true) {
          return data['data'];
        } else {
          throw Exception(data['message'] ?? 'Unknown error');
        }
      } else {
        throw Exception('HTTP Error: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network Error: $e');
    }
  }

  // Dashboard APIs
  Future<DashboardSummary> getDashboardSummary({int? month, int? year}) async {
    final query = [];
    if (month != null) query.add('month=$month');
    if (year != null) query.add('year=$year');
    final queryString = query.isNotEmpty ? '?${query.join('&')}' : '';

    final data = await _request('/dashboard/summary$queryString');
    return DashboardSummary.fromJson(data);
  }

  Future<List<LatestProduction>> getLatestProductions() async {
    final data = await _request('/dashboard/latest-productions');
    final List<dynamic> list = data ?? [];
    return list.map((e) => LatestProduction.fromJson(e)).toList();
  }

  Future<List<LatestSale>> getLatestSales() async {
    final data = await _request('/dashboard/latest-sales');
    final List<dynamic> list = data ?? [];
    return list.map((e) => LatestSale.fromJson(e)).toList();
  }

  Future<List<LowStockProduct>> getLowStock() async {
    final data = await _request('/dashboard/low-stock');
    final List<dynamic> list = data ?? [];
    return list.map((e) => LowStockProduct.fromJson(e)).toList();
  }

  Future<List<BestSellingProduct>> getBestSellingProducts(
      {int? month, int? year}) async {
    final query = [];
    if (month != null) query.add('month=$month');
    if (year != null) query.add('year=$year');
    final queryString = query.isNotEmpty ? '?${query.join('&')}' : '';

    final data = await _request('/dashboard/best-selling$queryString');
    final List<dynamic> list = data ?? [];
    return list.map((e) => BestSellingProduct.fromJson(e)).toList();
  }

  // Report APIs
  Future<Map<String, dynamic>> getProductionReport({
    required String startDate,
    required String endDate,
    String? category,
    String? type,
    int? productId,
  }) async {
    final body = {
      'start_date': startDate,
      'end_date': endDate,
      'category': category ?? 'Semua Kategori',
      'type': type ?? 'Semua Jenis',
      'product_id': productId,
    };

    final data =
        await _request('/reports/production', method: 'POST', body: body);
    return data;
  }

  Future<FinancialReport> getFinancialReport({
    required String startDate,
    required String endDate,
  }) async {
    final body = {
      'start_date': startDate,
      'end_date': endDate,
    };

    final data =
        await _request('/reports/financial', method: 'POST', body: body);
    return FinancialReport.fromJson(data);
  }

  Future<List<String>> getCategories() async {
    final data = await _request('/reports/categories');
    final List<dynamic> list = data ?? [];
    return list.map((e) => e.toString()).toList();
  }

  Future<List<Map<String, dynamic>>> getProducts() async {
    final data = await _request('/reports/products');
    final List<dynamic> list = data ?? [];
    return list
        .map((e) => {
              'id': e['id'],
              'name': e['name'],
            })
        .toList();
  }

  void dispose() {
    client.close();
  }
}

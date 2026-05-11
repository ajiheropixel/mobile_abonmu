import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:abonmu_app/services/api_service.dart';
import 'package:abonmu_app/models/report_model.dart';
import 'package:abonmu_app/models/production_model.dart';
import 'package:abonmu_app/utils/constants.dart';
import 'package:abonmu_app/utils/formatter.dart';
import 'package:abonmu_app/widgets/loading_widget.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> with SingleTickerProviderStateMixin {
  final ApiService _apiService = ApiService();
  
  late TabController _tabController;
  
  // Filter values
  DateTime _startDate = DateTime(2026, 2, 1);
  DateTime _endDate = DateTime(2026, 2, 28);
  String _selectedCategory = 'Semua Kategori';
  String _selectedType = 'Semua Jenis';
  String _selectedProduct = 'Semua Produk';
  
  List<String> _categories = ['Semua Kategori'];
  List<Map<String, dynamic>> _products = [{'id': 'Semua Produk', 'name': 'Semua Produk'}];
  
  // Report data
  Map<String, dynamic>? _productionReport;
  FinancialReport? _financialReport;
  
  bool _isLoading = false;
  bool _isLoadingFilters = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _fetchFilters();
  }

  Future<void> _fetchFilters() async {
    setState(() {
      _isLoadingFilters = true;
    });
    
    try {
      final categories = await _apiService.getCategories();
      final products = await _apiService.getProducts();
      
      setState(() {
        _categories = ['Semua Kategori', ...categories];
        _products = [
          {'id': 'Semua Produk', 'name': 'Semua Produk'},
          ...products,
        ];
        _isLoadingFilters = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _isLoadingFilters = false;
      });
    }
  }

  Future<void> _generateReport() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    final startDateStr = _formatDateForApi(_startDate);
    final endDateStr = _formatDateForApi(_endDate);

    try {
      if (_tabController.index == 0) {
        // Production Report
        final report = await _apiService.getProductionReport(
          startDate: startDateStr,
          endDate: endDateStr,
          category: _selectedCategory,
          type: _selectedType,
          productId: _selectedProduct != 'Semua Produk' 
              ? int.parse(_selectedProduct.toString()) 
              : null,
        );
        setState(() {
          _productionReport = report;
          _financialReport = null;
          _isLoading = false;
        });
      } else {
        // Financial Report
        final report = await _apiService.getFinancialReport(
          startDate: startDateStr,
          endDate: endDateStr,
        );
        setState(() {
          _financialReport = report;
          _productionReport = null;
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  String _formatDateForApi(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  String _formatDisplayDate(DateTime date) {
    return '${date.day.toString().padLeft(2,
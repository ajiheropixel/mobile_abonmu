class FinancialReport {
  final double totalSales;
  final double totalExpenses;
  final double netProfit;
  final List<SalesByProduct> salesByProduct;
  final List<ExpensesByCategory> expensesByCategory;

  FinancialReport({
    required this.totalSales,
    required this.totalExpenses,
    required this.netProfit,
    required this.salesByProduct,
    required this.expensesByCategory,
  });

  factory FinancialReport.fromJson(Map<String, dynamic> json) {
    return FinancialReport(
      totalSales: (json['total_sales'] ?? 0).toDouble(),
      totalExpenses: (json['total_expenses'] ?? 0).toDouble(),
      netProfit: (json['net_profit'] ?? 0).toDouble(),
      salesByProduct: (json['sales_by_product'] as List?)
              ?.map((e) => SalesByProduct.fromJson(e))
              .toList() ??
          [],
      expensesByCategory: (json['expenses_by_category'] as List?)
              ?.map((e) => ExpensesByCategory.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class SalesByProduct {
  final String productName;
  final int totalSold;
  final double totalRevenue;

  SalesByProduct({
    required this.productName,
    required this.totalSold,
    required this.totalRevenue,
  });

  factory SalesByProduct.fromJson(Map<String, dynamic> json) {
    return SalesByProduct(
      productName: json['product_name'] ?? '',
      totalSold: json['total_sold'] ?? 0,
      totalRevenue: (json['total_revenue'] ?? 0).toDouble(),
    );
  }
}

class ExpensesByCategory {
  final String category;
  final int transactionCount;
  final double totalAmount;

  ExpensesByCategory({
    required this.category,
    required this.transactionCount,
    required this.totalAmount,
  });

  factory ExpensesByCategory.fromJson(Map<String, dynamic> json) {
    return ExpensesByCategory(
      category: json['category'] ?? '',
      transactionCount: json['transaction_count'] ?? 0,
      totalAmount: (json['total_amount'] ?? 0).toDouble(),
    );
  }
}

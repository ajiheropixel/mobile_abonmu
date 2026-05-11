class DashboardSummary {
  final int totalProduction;
  final double totalSales;
  final int totalTransactions;
  final double avgPerTransaction;
  final double totalExpenses;
  final double netProfit;

  DashboardSummary({
    required this.totalProduction,
    required this.totalSales,
    required this.totalTransactions,
    required this.avgPerTransaction,
    required this.totalExpenses,
    required this.netProfit,
  });

  factory DashboardSummary.fromJson(Map<String, dynamic> json) {
    return DashboardSummary(
      totalProduction: json['total_production'] ?? 0,
      totalSales: (json['total_sales'] ?? 0).toDouble(),
      totalTransactions: json['total_transactions'] ?? 0,
      avgPerTransaction: (json['avg_per_transaction'] ?? 0).toDouble(),
      totalExpenses: (json['total_expenses'] ?? 0).toDouble(),
      netProfit: (json['net_profit'] ?? 0).toDouble(),
    );
  }
}

class LatestSale {
  final int id;
  final String invoiceNumber;
  final String customerName;
  final double totalAmount;
  final String date;

  LatestSale({
    required this.id,
    required this.invoiceNumber,
    required this.customerName,
    required this.totalAmount,
    required this.date,
  });

  factory LatestSale.fromJson(Map<String, dynamic> json) {
    return LatestSale(
      id: json['id'] ?? 0,
      invoiceNumber: json['invoice_number'] ?? '',
      customerName: json['customer_name'] ?? 'Umum',
      totalAmount: (json['total_amount'] ?? 0).toDouble(),
      date: json['date'] ?? '',
    );
  }
}

class BestSellingProduct {
  final String name;
  final int totalQuantity;

  BestSellingProduct({
    required this.name,
    required this.totalQuantity,
  });

  factory BestSellingProduct.fromJson(Map<String, dynamic> json) {
    return BestSellingProduct(
      name: json['name'] ?? '',
      totalQuantity: json['total_quantity'] ?? 0,
    );
  }
}

class LowStockProduct {
  final int id;
  final String name;
  final int stock;
  final String unit;

  LowStockProduct({
    required this.id,
    required this.name,
    required this.stock,
    required this.unit,
  });

  factory LowStockProduct.fromJson(Map<String, dynamic> json) {
    return LowStockProduct(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      stock: json['stock'] ?? 0,
      unit: json['unit'] ?? 'bungkus',
    );
  }
}

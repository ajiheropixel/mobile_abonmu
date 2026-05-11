class ProductionSummary {
  final int totalProduction;
  final int routineProduction;
  final int orderProduction;
  final int totalTransactions;

  ProductionSummary({
    required this.totalProduction,
    required this.routineProduction,
    required this.orderProduction,
    required this.totalTransactions,
  });

  factory ProductionSummary.fromJson(Map<String, dynamic> json) {
    return ProductionSummary(
      totalProduction: json['total_production'] ?? 0,
      routineProduction: json['routine_production'] ?? 0,
      orderProduction: json['order_production'] ?? 0,
      totalTransactions: json['total_transactions'] ?? 0,
    );
  }
}

class ProductionByProduct {
  final String productName;
  final int totalProduction;
  final int routineProduction;
  final int orderProduction;

  ProductionByProduct({
    required this.productName,
    required this.totalProduction,
    required this.routineProduction,
    required this.orderProduction,
  });

  factory ProductionByProduct.fromJson(Map<String, dynamic> json) {
    return ProductionByProduct(
      productName: json['product_name'] ?? '',
      totalProduction: json['total_production'] ?? 0,
      routineProduction: json['routine_production'] ?? 0,
      orderProduction: json['order_production'] ?? 0,
    );
  }
}

class LatestProduction {
  final int id;
  final String productName;
  final String date;
  final int quantity;
  final String type;

  LatestProduction({
    required this.id,
    required this.productName,
    required this.date,
    required this.quantity,
    required this.type,
  });

  factory LatestProduction.fromJson(Map<String, dynamic> json) {
    return LatestProduction(
      id: json['id'] ?? 0,
      productName: json['product_name'] ?? '',
      date: json['date'] ?? '',
      quantity: json['quantity'] ?? 0,
      type: json['type'] ?? 'rutin',
    );
  }
}

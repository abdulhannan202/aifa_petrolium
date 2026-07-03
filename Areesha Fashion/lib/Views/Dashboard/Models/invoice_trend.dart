class Invoice {
  final int id;
  final String customer;
  final DateTime invoiceDate;
  final DateTime taxPeriod;
  final String documentType;
  final String paymentMode;
  final double subTotal;
  final double salesTax;
  final double totalAmount;
  final String status;

  Invoice({
    required this.id,
    required this.customer,
    required this.invoiceDate,
    required this.taxPeriod,
    required this.documentType,
    required this.paymentMode,
    required this.subTotal,
    required this.salesTax,
    required this.totalAmount,
    required this.status,
  });

  factory Invoice.fromJson(Map<String, dynamic> json) {
    return Invoice(
      id: json['invoice_id'] ?? 0,
      customer: json['customer'] ?? '',
      invoiceDate: DateTime.tryParse(json['invoice_date'] ?? '') ??
          DateTime.now(),
      taxPeriod: DateTime.tryParse(json['tax_period'] ?? '') ??
          DateTime.now(),
      documentType: json['document_type'] ?? '',
      paymentMode: json['payment_mode'] ?? '',
      subTotal:
      double.tryParse(json['sub_total'].toString()) ?? 0.0,
      salesTax:
      double.tryParse(json['sales_tax'].toString()) ?? 0.0,
      totalAmount:
      double.tryParse(json['total_amount'].toString()) ?? 0.0,

      // API doesn't contain status
      status: json['status']?.toString() ?? '',
    );
  }
}


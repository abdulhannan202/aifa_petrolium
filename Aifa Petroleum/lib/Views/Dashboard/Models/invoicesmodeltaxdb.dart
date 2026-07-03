class InvoiceSummaryModel {
  final bool success;
  final String? message;
  final InvoiceSummaryData? data;

  InvoiceSummaryModel({
    required this.success,
    this.message,
    this.data,
  });

  factory InvoiceSummaryModel.fromJson(Map<String, dynamic> json) {
    return InvoiceSummaryModel(
      success: json['success'] ?? false,
      message: json['message'],
      data: json['data'] != null
          ? InvoiceSummaryData.fromJson(json['data'])
          : null,
    );
  }
}

class InvoiceSummaryData {
  int? invoiceCount;
  double? totalAmount;
  double? salesTax;
  double? salesTaxPercent;
  double? federalExciseDuty;
  double? fedPercent;
  double? fbrFurtherTax;
  double? furtherTaxPercent;
  double? exclusiveTax;

  InvoiceSummaryData({
    this.invoiceCount,
    this.totalAmount,
    this.salesTax,
    this.salesTaxPercent,
    this.federalExciseDuty,
    this.fedPercent,
    this.fbrFurtherTax,
    this.furtherTaxPercent,
    this.exclusiveTax,
  });

  factory InvoiceSummaryData.fromJson(Map<String, dynamic> json) {
    return InvoiceSummaryData(
      invoiceCount: json['invoice_count'],
      totalAmount: (json['total_amount'] as num?)?.toDouble(),
      salesTax: (json['sales_tax'] as num?)?.toDouble(),
      salesTaxPercent: (json['sales_tax_percent'] as num?)?.toDouble(),
      federalExciseDuty: (json['federal_excise_duty'] as num?)?.toDouble(),
      fedPercent: (json['fed_percent'] as num?)?.toDouble(),
      fbrFurtherTax: (json['fbr_further_tax'] as num?)?.toDouble(),
      furtherTaxPercent: (json['further_tax_percent'] as num?)?.toDouble(),
      exclusiveTax: (json['exclusive_tax'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "invoice_count": invoiceCount,
      "total_amount": totalAmount,
      "sales_tax": salesTax,
      "sales_tax_percent": salesTaxPercent,
      "federal_excise_duty": federalExciseDuty,
      "fed_percent": fedPercent,
      "fbr_further_tax": fbrFurtherTax,
      "further_tax_percent": furtherTaxPercent,
      "exclusive_tax": exclusiveTax,
    };
  }
}
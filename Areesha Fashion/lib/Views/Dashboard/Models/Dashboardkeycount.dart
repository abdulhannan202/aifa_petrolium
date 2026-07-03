// class Dashboardfbrcount {
//   bool? success;
//   String? message;
//   InvoiceData? data;
//
//   Dashboardfbrcount({this.success, this.message, this.data});
//
//   Dashboardfbrcount.fromJson(Map<String, dynamic> json) {
//     success = json['success'];
//     message = json['message'];
//     data = json['data'] != null ? InvoiceData.fromJson(json['data']) : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> dataMap = <String, dynamic>{};
//     dataMap['success'] = success;
//     dataMap['message'] = message;
//     if (data != null) {
//       dataMap['data'] = data!.toJson();
//     }
//     return dataMap;
//   }
// }

// class InvoiceData {
//   int? invoiceCount;
//   dynamic totalAmount;
//   dynamic salesTax;
//   dynamic salesTaxPercent;
//   dynamic federalExciseDuty;
//   dynamic fedPercent;
//   dynamic fbrFurtherTax;
//   dynamic furtherTaxPercent;
//   dynamic exclusiveTax;
//
//   InvoiceData({
//     this.invoiceCount,
//     this.totalAmount,
//     this.salesTax,
//     this.salesTaxPercent,
//     this.federalExciseDuty,
//     this.fedPercent,
//     this.fbrFurtherTax,
//     this.furtherTaxPercent,
//     this.exclusiveTax,
//   });
//
//   InvoiceData.fromJson(Map<String, dynamic> json) {
//     invoiceCount = json['invoice_count'];
//     totalAmount = json['total_amount'];
//     salesTax = json['sales_tax'];
//     salesTaxPercent = json['sales_tax_percent'];
//     federalExciseDuty = json['federal_excise_duty'];
//     fedPercent = json['fed_percent'];
//     fbrFurtherTax = json['fbr_further_tax'];
//     furtherTaxPercent = json['further_tax_percent'];
//     exclusiveTax = json['exclusive_tax'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> map = <String, dynamic>{};
//
//     map['invoice_count'] = invoiceCount;
//     map['total_amount'] = totalAmount;
//     map['sales_tax'] = salesTax;
//     map['sales_tax_percent'] = salesTaxPercent;
//     map['federal_excise_duty'] = federalExciseDuty;
//     map['fed_percent'] = fedPercent;
//     map['fbr_further_tax'] = fbrFurtherTax;
//     map['further_tax_percent'] = furtherTaxPercent;
//     map['exclusive_tax'] = exclusiveTax;
//
//     return map;
//   }
// }
class Dashboardfbrcount {
  String? status;
  int? code;
  String? message;
  InvoiceData? data;

  Dashboardfbrcount({this.status, this.code, this.message, this.data});

  Dashboardfbrcount.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    code = json['code'];
    message = json['message'];
    data = json['data'] != null ? new InvoiceData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['code'] = this.code;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class InvoiceData {
  int? resStatus;
  String? resMessage;
  dynamic totalFbrInvoices;
  dynamic salesTaxCollected;
  dynamic exclusiveTax;
  dynamic totalAmount;

  InvoiceData(
      {this.resStatus,
        this.resMessage,
        this.totalFbrInvoices,
        this.salesTaxCollected,
        this.exclusiveTax,
        this.totalAmount});

  InvoiceData.fromJson(Map<String, dynamic> json) {
    resStatus = json['res_status'];
    resMessage = json['res_message'];
    totalFbrInvoices = json['total_fbr_invoices'];
    salesTaxCollected = json['sales_tax_collected'];
    exclusiveTax = json['exclusive_tax'];
    totalAmount = json['total_amount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['res_status'] = this.resStatus;
    data['res_message'] = this.resMessage;
    data['total_fbr_invoices'] = this.totalFbrInvoices;
    data['sales_tax_collected'] = this.salesTaxCollected;
    data['exclusive_tax'] = this.exclusiveTax;
    data['total_amount'] = this.totalAmount;
    return data;
  }
}


class ReportfilterData {
  bool? success;
  String? message;
  List<ReportDatalist>? data;
  int? count;
  Filters? filters;
  String? timestamp;

  ReportfilterData(
      {this.success,
        this.message,
        this.data,
        this.count,
        this.filters,
        this.timestamp});

  ReportfilterData.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <ReportDatalist>[];
      json['data'].forEach((v) {
        data!.add(new ReportDatalist.fromJson(v));
      });
    }
    count = json['count'];
    filters =
    json['filters'] != null ? new Filters.fromJson(json['filters']) : null;
    timestamp = json['timestamp'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['count'] = this.count;
    if (this.filters != null) {
      data['filters'] = this.filters!.toJson();
    }
    data['timestamp'] = this.timestamp;
    return data;
  }
}
class ReportDatalist {
  int? id;
  String? customer;
  String? invoiceDate;
  String? taxPeriod;
  String? documentType;
  String? paymentMode;
  String? subTotal;
  String? salesTax;
  String? federalExciseDuty;
  String? totalAmount;
  int? mandatoryFieldComplete;
  int? taxRateValidate;
  int? fbrFormatCompliant;
  String? additionalNotes;
  String? createdBy;
  String? createdDate;
  Null? updatedBy;
  Null? updatedDate;
  String? vehicleNo;
  String? invoiceNo;
  String? companyName;
  String? companyAddress;
  String? companyNtn;
  String? companyStn;
  String? customerName;
  String? customerAddress;
  String? customerNtn;
  String? customerStn;
  String? brokerName;
  String? fbrInvoiceNo;
  String? excelData;
  String? status;
  String? companyProvince;
  String? customerProvince;

  ReportDatalist(
      {this.id,
        this.customer,
        this.invoiceDate,
        this.taxPeriod,
        this.documentType,
        this.paymentMode,
        this.subTotal,
        this.salesTax,
        this.federalExciseDuty,
        this.totalAmount,
        this.mandatoryFieldComplete,
        this.taxRateValidate,
        this.fbrFormatCompliant,
        this.additionalNotes,
        this.createdBy,
        this.createdDate,
        this.updatedBy,
        this.updatedDate,
        this.vehicleNo,
        this.invoiceNo,
        this.companyName,
        this.companyAddress,
        this.companyNtn,
        this.companyStn,
        this.customerName,
        this.customerAddress,
        this.customerNtn,
        this.customerStn,
        this.brokerName,
        this.fbrInvoiceNo,
        this.excelData,
        this.status,
        this.companyProvince,
        this.customerProvince});

  ReportDatalist.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    customer = json['customer'];
    invoiceDate = json['invoice_date'];
    taxPeriod = json['tax_period'];
    documentType = json['document_type'];
    paymentMode = json['payment_mode'];
    subTotal = json['sub_total'];
    salesTax = json['sales_tax'];
    federalExciseDuty = json['federal_excise_duty'];
    totalAmount = json['total_amount'];
    mandatoryFieldComplete = json['mandatory_field_complete'];
    taxRateValidate = json['tax_rate_validate'];
    fbrFormatCompliant = json['fbr_format_compliant'];
    additionalNotes = json['additional_notes'];
    createdBy = json['created_by'];
    createdDate = json['created_date'];
    updatedBy = json['updated_by'];
    updatedDate = json['updated_date'];
    vehicleNo = json['vehicle_no'];
    invoiceNo = json['invoice_no'];
    companyName = json['company_name'];
    companyAddress = json['company_address'];
    companyNtn = json['company_ntn'];
    companyStn = json['company_stn'];
    customerName = json['customer_name'];
    customerAddress = json['customer_address'];
    customerNtn = json['customer_ntn'];
    customerStn = json['customer_stn'];
    brokerName = json['broker_name'];
    fbrInvoiceNo = json['fbr_invoice_no'];
    excelData = json['excel_data'];
    status = json['status'];
    companyProvince = json['company_province'];
    customerProvince = json['customer_province'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['customer'] = this.customer;
    data['invoice_date'] = this.invoiceDate;
    data['tax_period'] = this.taxPeriod;
    data['document_type'] = this.documentType;
    data['payment_mode'] = this.paymentMode;
    data['sub_total'] = this.subTotal;
    data['sales_tax'] = this.salesTax;
    data['federal_excise_duty'] = this.federalExciseDuty;
    data['total_amount'] = this.totalAmount;
    data['mandatory_field_complete'] = this.mandatoryFieldComplete;
    data['tax_rate_validate'] = this.taxRateValidate;
    data['fbr_format_compliant'] = this.fbrFormatCompliant;
    data['additional_notes'] = this.additionalNotes;
    data['created_by'] = this.createdBy;
    data['created_date'] = this.createdDate;
    data['updated_by'] = this.updatedBy;
    data['updated_date'] = this.updatedDate;
    data['vehicle_no'] = this.vehicleNo;
    data['invoice_no'] = this.invoiceNo;
    data['company_name'] = this.companyName;
    data['company_address'] = this.companyAddress;
    data['company_ntn'] = this.companyNtn;
    data['company_stn'] = this.companyStn;
    data['customer_name'] = this.customerName;
    data['customer_address'] = this.customerAddress;
    data['customer_ntn'] = this.customerNtn;
    data['customer_stn'] = this.customerStn;
    data['broker_name'] = this.brokerName;
    data['fbr_invoice_no'] = this.fbrInvoiceNo;
    data['excel_data'] = this.excelData;
    data['status'] = this.status;
    data['company_province'] = this.companyProvince;
    data['customer_province'] = this.customerProvince;
    return data;
  }
}

class Filters {
  String? status;
  String? fromDate;
  String? toDate;
  String? customerName;

  Filters({this.status, this.fromDate, this.toDate, this.customerName});

  Filters.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    fromDate = json['from_date'];
    toDate = json['to_date'];
    customerName = json['customer_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['from_date'] = this.fromDate;
    data['to_date'] = this.toDate;
    data['customer_name'] = this.customerName;
    return data;
  }
}


class RecentActivity1 {
  String? status;
  int? code;
  String? message;
  List<RecentData1>? data;

  RecentActivity1({this.status, this.code, this.message, this.data});

  RecentActivity1.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    code = json['code'];
    message = json['message'];
    if (json['data'] != null) {
      data = <RecentData1>[];
      json['data'].forEach((v) {
        data!.add(new RecentData1.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['code'] = this.code;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class RecentData1 {
  int? resStatus;
  String? resMessage;
  int? invoiceId;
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

  RecentData1(
      {this.resStatus,
        this.resMessage,
        this.invoiceId,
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

  RecentData1.fromJson(Map<String, dynamic> json) {
    resStatus = json['res_status'];
    resMessage = json['res_message'];
    invoiceId = json['invoice_id'];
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
    data['res_status'] = this.resStatus;
    data['res_message'] = this.resMessage;
    data['invoice_id'] = this.invoiceId;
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

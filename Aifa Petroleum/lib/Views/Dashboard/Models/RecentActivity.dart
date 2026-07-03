class RecentActivity {
  String? status;
  int? code;
  String? message;
  List<RecentData>? data;

  RecentActivity({this.status, this.code, this.message, this.data});

  RecentActivity.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    code = json['code'];
    message = json['message'];
    if (json['data'] != null) {
      data = <RecentData>[];
      json['data'].forEach((v) {
        data!.add(new RecentData.fromJson(v));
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

class RecentData {
  int? invoiceId;
  String? customer;
  String? invoiceDate;
  String? taxPeriod;
  String? documentType;
  String? paymentMode;
  String? subTotal;
  String? salesTax;
  String? federalExciseDuty;
  dynamic totalAmount;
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
  String? companyProvince;
  String? companyNtn;
  String? companyStn;
  String? customerName;
  String? customerAddress;
  String? customerProvince;
  String? customerNtn;
  String? customerStn;
  String? brokerName;
  String? fbrInvoiceNo;
  String? excelData;
  String? status;
  int? itemId;
  String? productName;
  String? hsCode;
  String? qty;
  String? unitPrice;
  int? stRate;
  String? itemTotalAmount;
  String? itemCreatedBy;
  String? itemCreatedDate;
  Null? itemUpdatedBy;
  Null? itemUpdatedDate;
  String? fbrSaleType;
  String? fbrRate;
  String? fbrExtraTax;
  String? fbrFurtherTax;
  String? fbrSroNo;
  String? fbrItemSroNo;
  String? fbrInvoiceRefNo;
  String? fbrReasons;
  String? fbrReasonRemarks;
  String? fbrProductDescp;
  String? fbrValidationDetails;
  String? tonPrice;
  String? inclusiveTax;
  dynamic exclusiveTax;
  Null? itemIdentifier;
  Null? itemCode;
  String? unitOfMeasure;
  dynamic totalFbrInvoices;
  dynamic salesTaxCollected;


  RecentData(
      {this.invoiceId,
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
        this.companyProvince,
        this.companyNtn,
        this.companyStn,
        this.customerName,
        this.customerAddress,
        this.customerProvince,
        this.customerNtn,
        this.customerStn,
        this.brokerName,
        this.fbrInvoiceNo,
        this.excelData,
        this.status,
        this.itemId,
        this.productName,
        this.hsCode,
        this.qty,
        this.unitPrice,
        this.stRate,
        this.itemTotalAmount,
        this.itemCreatedBy,
        this.itemCreatedDate,
        this.itemUpdatedBy,
        this.itemUpdatedDate,
        this.fbrSaleType,
        this.fbrRate,
        this.fbrExtraTax,
        this.fbrFurtherTax,
        this.fbrSroNo,
        this.fbrItemSroNo,
        this.fbrInvoiceRefNo,
        this.fbrReasons,
        this.fbrReasonRemarks,
        this.fbrProductDescp,
        this.fbrValidationDetails,
        this.tonPrice,
        this.inclusiveTax,
        this.exclusiveTax,
        this.itemIdentifier,
        this.itemCode,
        this.unitOfMeasure,
        this.totalFbrInvoices,
        this.salesTaxCollected
       });

  RecentData.fromJson(Map<String, dynamic> json) {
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
    companyProvince = json['company_province'];
    companyNtn = json['company_ntn'];
    companyStn = json['company_stn'];
    customerName = json['customer_name'];
    customerAddress = json['customer_address'];
    customerProvince = json['customer_province'];
    customerNtn = json['customer_ntn'];
    customerStn = json['customer_stn'];
    brokerName = json['broker_name'];
    fbrInvoiceNo = json['fbr_invoice_no'];
    excelData = json['excel_data'];
    status = json['status'];
    itemId = json['item_id'];
    productName = json['product_name'];
    hsCode = json['hs_code'];
    qty = json['qty'];
    unitPrice = json['unit_price'];
    stRate = json['st_rate'];
    itemTotalAmount = json['item_total_amount'];
    itemCreatedBy = json['item_created_by'];
    itemCreatedDate = json['item_created_date'];
    itemUpdatedBy = json['item_updated_by'];
    itemUpdatedDate = json['item_updated_date'];
    fbrSaleType = json['fbr_sale_type'];
    fbrRate = json['fbr_rate'];
    fbrExtraTax = json['fbr_extra_tax'];
    fbrFurtherTax = json['fbr_further_tax'];
    fbrSroNo = json['fbr_sro_no'];
    fbrItemSroNo = json['fbr_item_sro_no'];
    fbrInvoiceRefNo = json['fbr_invoice_ref_no'];
    fbrReasons = json['fbr_reasons'];
    fbrReasonRemarks = json['fbr_reason_remarks'];
    fbrProductDescp = json['fbr_product_descp'];
    fbrValidationDetails = json['fbr_validation_details'];
    tonPrice = json['ton_price'];
    inclusiveTax = json['inclusive_tax'];
    exclusiveTax = json['exclusive_tax'];
    itemIdentifier = json['item_identifier'];
    itemCode = json['item_code'];
    unitOfMeasure = json['unit_of_measure'];
    totalFbrInvoices = json['total_fbr_invoices'];
    salesTaxCollected = json['sales_tax_collected'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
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
    data['company_province'] = this.companyProvince;
    data['company_ntn'] = this.companyNtn;
    data['company_stn'] = this.companyStn;
    data['customer_name'] = this.customerName;
    data['customer_address'] = this.customerAddress;
    data['customer_province'] = this.customerProvince;
    data['customer_ntn'] = this.customerNtn;
    data['customer_stn'] = this.customerStn;
    data['broker_name'] = this.brokerName;
    data['fbr_invoice_no'] = this.fbrInvoiceNo;
    data['excel_data'] = this.excelData;
    data['status'] = this.status;
    data['item_id'] = this.itemId;
    data['product_name'] = this.productName;
    data['hs_code'] = this.hsCode;
    data['qty'] = this.qty;
    data['unit_price'] = this.unitPrice;
    data['st_rate'] = this.stRate;
    data['item_total_amount'] = this.itemTotalAmount;
    data['item_created_by'] = this.itemCreatedBy;
    data['item_created_date'] = this.itemCreatedDate;
    data['item_updated_by'] = this.itemUpdatedBy;
    data['item_updated_date'] = this.itemUpdatedDate;
    data['fbr_sale_type'] = this.fbrSaleType;
    data['fbr_rate'] = this.fbrRate;
    data['fbr_extra_tax'] = this.fbrExtraTax;
    data['fbr_further_tax'] = this.fbrFurtherTax;
    data['fbr_sro_no'] = this.fbrSroNo;
    data['fbr_item_sro_no'] = this.fbrItemSroNo;
    data['fbr_invoice_ref_no'] = this.fbrInvoiceRefNo;
    data['fbr_reasons'] = this.fbrReasons;
    data['fbr_reason_remarks'] = this.fbrReasonRemarks;
    data['fbr_product_descp'] = this.fbrProductDescp;
    data['fbr_validation_details'] = this.fbrValidationDetails;
    data['ton_price'] = this.tonPrice;
    data['inclusive_tax'] = this.inclusiveTax;
    data['exclusive_tax'] = this.exclusiveTax;
    data['item_identifier'] = this.itemIdentifier;
    data['item_code'] = this.itemCode;
    data['unit_of_measure'] = this.unitOfMeasure;
    data['total_fbr_invoices'] = this.totalFbrInvoices;
    data['sales_tax_collected'] = this.salesTaxCollected;
    return data;
  }
}

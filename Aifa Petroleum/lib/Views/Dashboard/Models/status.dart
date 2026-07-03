class Status {
  bool? success;
  String? message;
  StatusData? data;

  Status({this.success, this.message, this.data});

  Status.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? new StatusData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class StatusData {
  String? approvedCount;
  String? createdCount;
  String? pendingCount;

  StatusData({this.approvedCount, this.createdCount, this.pendingCount});

  StatusData.fromJson(Map<String, dynamic> json) {
    approvedCount = json['approved_count'];
    createdCount = json['created_count'];
    pendingCount = json['pending_count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['approved_count'] = this.approvedCount;
    data['created_count'] = this.createdCount;
    data['pending_count'] = this.pendingCount;
    return data;
  }
}

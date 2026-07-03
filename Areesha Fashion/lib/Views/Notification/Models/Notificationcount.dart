class Notificationcount {
  bool? success;
  List<Notifications>? notifications;
  int? unreadCount;

  Notificationcount({this.success, this.notifications, this.unreadCount});

  Notificationcount.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['notifications'] != null) {
      notifications = <Notifications>[];
      json['notifications'].forEach((v) {
        notifications!.add(new Notifications.fromJson(v));
      });
    }
    unreadCount = json['unreadCount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    if (this.notifications != null) {
      data['notifications'] =
          this.notifications!.map((v) => v.toJson()).toList();
    }
    data['unreadCount'] = this.unreadCount;
    return data;
  }
}

class Notifications {
  int? id;
  String? title;
  String? message;
  bool? isRead;
  String? createdAt;
  int? invoiceId;

  Notifications(
      {this.id,
        this.title,
        this.message,
        this.isRead,
        this.createdAt,
        this.invoiceId});

  Notifications.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    message = json['message'];
    isRead = json['is_read'];
    createdAt = json['created_at'];
    invoiceId = json['invoice_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['message'] = this.message;
    data['is_read'] = this.isRead;
    data['created_at'] = this.createdAt;
    data['invoice_id'] = this.invoiceId;
    return data;
  }
}

class ServiceModel {
  String? status;
  int? statusCode;
  String? message;
  ServiceDataModel? data;

  ServiceModel({this.status, this.statusCode, this.message, this.data});

  ServiceModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    statusCode = json['status_code'];
    message = json['message'];
    data = json['data'] != null ? new ServiceDataModel.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['status_code'] = this.statusCode;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class ServiceDataModel {
  List<ServiceListModel>? list;

  ServiceDataModel({this.list});

  ServiceDataModel.fromJson(Map<String, dynamic> json) {
    if (json['list'] != null) {
      list = <ServiceListModel>[];
      json['list'].forEach((v) => list!.add(new ServiceListModel.fromJson(v)));
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.list != null) {
      data['list'] = this.list!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ServiceListModel {
  String? serviceId;
  String? serviceName;

  ServiceListModel({this.serviceId, this.serviceName});

  ServiceListModel.fromJson(Map<String, dynamic> json) {
    serviceId = json['service_id'];
    serviceName = json['service_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['service_id'] = this.serviceId;
    data['service_name'] = this.serviceName;
    return data;
  }
}

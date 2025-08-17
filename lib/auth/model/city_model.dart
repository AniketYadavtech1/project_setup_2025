class CityModel {
  String? status;
  int? statusCode;
  List<CityList>? citylist;

  CityModel({this.status, this.statusCode, this.citylist});

  CityModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    statusCode = json['status_code'];
    if (json['citylist'] != null) {
      citylist = <CityList>[];
      json['citylist'].forEach((v) {
        citylist!.add(new CityList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['status_code'] = this.statusCode;
    if (this.citylist != null) {
      data['citylist'] = this.citylist!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CityList {
  String? id;
  String? name;
  String? stateId;

  CityList({this.id, this.name, this.stateId});

  CityList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    stateId = json['state_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['state_id'] = this.stateId;
    return data;
  }
}

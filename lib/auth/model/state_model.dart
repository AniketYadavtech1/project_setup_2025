class StateModel {
  String? status;
  int? statusCode;
  List<StateList>? statelist;

  StateModel({this.status, this.statusCode, this.statelist});

  StateModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    statusCode = json['status_code'];
    if (json['statelist'] != null) {
      statelist = <StateList>[];
      json['statelist'].forEach((v) {
        statelist!.add(new StateList.fromJson(v));
      });
    }
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['status_code'] = this.statusCode;
    if (this.statelist != null) {
      data['statelist'] = this.statelist!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class StateList {
  String? id;
  String? name;
  String? countryId;

  StateList({this.id, this.name, this.countryId});

  StateList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    countryId = json['country_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['country_id'] = this.countryId;
    return data;
  }
}

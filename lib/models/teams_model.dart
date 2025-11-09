class TeamModel {
  final int id;
  final String name;

  TeamModel(this.id, this.name);

  factory TeamModel.fromJson(Map<String, dynamic> json) {
    return TeamModel(
      int.parse(json['id']),
      json['name'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }

  factory TeamModel.fromDriftJson(Map<String, dynamic> json) => TeamModel(json["id"],  json["name"]);

}


class TeamsList {
    List<TeamModel>? data;

    TeamsList({
        this.data,
    });

    // factory TeamsList.fromJson(Map<String, dynamic> json)  { 
  static Future<TeamsList> fromJson(List<dynamic> jsonList) async {
  List<TeamModel> teamModels = jsonList
      .map((x) => TeamModel.fromJson(x as Map<String, dynamic>))
      .toList();

//   return TeamsList(data: teamModels);
// }

    return TeamsList(
      data: teamModels,
    );

    }
}
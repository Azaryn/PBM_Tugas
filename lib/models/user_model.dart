class UserModel {
  final int? id;
  final String? name;
  final String? nim;
  final String? token;

  UserModel({
    this.id,
    this.name,
    this.nim,
    this.token,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      nim: json['nim'],
      token: json['token'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'nim': nim,
      'token': token,
    };
  }
}

class UserModel {
  final String id;
  final String name;
  final String avatar;
  final String phone;

  const UserModel({
    required this.id,
    required this.name,
    required this.avatar,
    required this.phone,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: json['id'] as String,
    name: json['name'] as String,
    avatar: json['avatar'] as String,
    phone: json['phone'] as String,
  );
}

class AppUser {
  final String id;
  final String? name;
  final String? email;
  final String? imageUrl;

  AppUser({required this.id, this.name, this.email, this.imageUrl});

  static AppUser emptyUser = AppUser(
    id: '0',
    name: 'TestUser',
    email: 'test@planet.com',
    imageUrl: null,
  );

  factory AppUser.fromMap(Map<String, dynamic> data) {
    return AppUser(
      id: data['id'],
      name: data['name'],
      email: data['email'],
      imageUrl: data['imageUrl'],
    );
  }

  AppUser copyWith({
    String? id,
    String? name,
    String? email,
    String? imageUrl,
  }) {
    return AppUser(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'email': email, 'imageUrl': imageUrl};
  }

  @override
  String toString() =>
      'AppUser(id: $id, name: $name, email: $email, imageUrl: $imageUrl)';
}

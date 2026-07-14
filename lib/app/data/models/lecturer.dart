class Lecturer {
  final String id;
  final String username;
  final String password;
  final String name;
  final String nip;
  final String email;
  final bool deleted;
  final DateTime? deletedAt;

  Lecturer({
    required this.id,
    required this.username,
    required this.password,
    required this.name,
    required this.nip,
    required this.email,
    this.deleted = false,
    this.deletedAt,
  });

  factory Lecturer.fromMap(Map<String, dynamic> map) {
    return Lecturer(
      id: map['id'],
      username: map['username'],
      password: map['password'],
      name: map['name'],
      nip: map['nip'],
      email: map['email'],
      deleted: map['deleted'] == 1,
      deletedAt: map['deletedAt'] != null
          ? DateTime.parse(map['deletedAt'])
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'username': username,
      'password': password,
      'name': name,
      'nip': nip,
      'email': email,
      'deleted': deleted ? 1 : 0,
      'deletedAt': deletedAt?.toIso8601String(),
    };
  }
}
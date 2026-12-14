class AppUser {
  final String id;
  final String username;
  final String email;
  final bool isAdmin;
  final bool isPremium;

  const AppUser({
    required this.id,
    required this.username,
    required this.email,
    this.isAdmin = false,
    this.isPremium = false,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'username': username,
        'email': email,
        'isAdmin': isAdmin,
        'isPremium': isPremium,
      };

  factory AppUser.fromMap(Map<String, dynamic> map) => AppUser(
        id: map['id'] as String,
        username: map['username'] as String,
        email: map['email'] as String,
        isAdmin: map['isAdmin'] as bool? ?? false,
        isPremium: map['isPremium'] as bool? ?? false,
      );
}
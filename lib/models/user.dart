enum UserRole { patient, therapist }

class AppUser {
  final String id;
  final String email;
  final String displayName;
  final UserRole role;

  AppUser({
    required this.id,
    required this.email,
    required this.displayName,
    required this.role,
  });
}

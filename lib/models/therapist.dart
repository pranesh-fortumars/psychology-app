import 'package:clarity_mind/models/user.dart';

class Therapist extends AppUser {
  final String specialization;
  final String bio;
  final double hourlyRate;
  final List<String> availableTimeSlots;

  Therapist({
    required String id,
    required String email,
    required String displayName,
    this.specialization = '',
    this.bio = '',
    this.hourlyRate = 0.0,
    this.availableTimeSlots = const [],
  }) : super(
          id: id,
          email: email,
          displayName: displayName,
          role: UserRole.therapist,
        );
}


import 'package:clarity_mind/models/therapist.dart';
import 'package:clarity_mind/models/appointment.dart';

final List<Therapist> dummyTherapists = [
  Therapist(
    id: '1',
    displayName: 'Dr. Evelyn Reed',
    email: 'evelyn.reed@example.com',
    specialization: 'Cognitive Behavioral Therapy',
    bio: 'Dr. Reed is a licensed clinical psychologist with over 10 years of experience in treating anxiety, depression, and trauma.',
    hourlyRate: 150.0,
    availableTimeSlots: ['9:00 AM', '11:00 AM', '2:00 PM'],
  ),
  Therapist(
    id: '2',
    displayName: 'Dr. Marcus Thorne',
    email: 'marcus.thorne@example.com',
    specialization: 'Psychodynamic Therapy',
    bio: 'Dr. Thorne specializes in helping clients explore unconscious patterns and improve self-awareness.',
    hourlyRate: 180.0,
    availableTimeSlots: ['10:00 AM', '1:00 PM', '3:00 PM'],
  ),
  Therapist(
    id: '3',
    displayName: 'Dr. Lena Petrova',
    email: 'lena.petrova@example.com',
    specialization: 'Humanistic Therapy',
    bio: 'Dr. Petrova focuses on personal growth and self-actualization, empowering clients to reach their full potential.',
    hourlyRate: 160.0,
    availableTimeSlots: ['9:30 AM', '11:30 AM', '2:30 PM'],
  ),
];

final List<Appointment> dummyAppointments = [
  Appointment(
    id: '1',
    patientId: 'user1',
    therapistId: '1',
    dateTime: DateTime.now().add(const Duration(days: 2, hours: 3)),
    status: AppointmentStatus.scheduled,
  ),
  Appointment(
    id: '2',
    patientId: 'user1',
    therapistId: '2',
    dateTime: DateTime.now().add(const Duration(days: 5, hours: 1)),
    status: AppointmentStatus.scheduled,
  ),
];

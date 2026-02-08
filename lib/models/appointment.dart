

enum AppointmentStatus { scheduled, completed, cancelled }

class Appointment {
  final String id;
  final String patientId;
  final String therapistId;
  final DateTime dateTime;
  final AppointmentStatus status;

  Appointment({
    required this.id,
    required this.patientId,
    required this.therapistId,
    required this.dateTime,
    this.status = AppointmentStatus.scheduled,
  });
}

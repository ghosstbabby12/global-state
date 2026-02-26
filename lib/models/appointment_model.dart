import 'doctor_model.dart';

class AppointmentModel {
  final DoctorModel doctor;
  final String date;
  final String consultationType;

  AppointmentModel({
    required this.doctor,
    required this.date,
    required this.consultationType,
  });

  AppointmentModel copyWith({
    DoctorModel? doctor,
    String? date,
    String? consultationType,
  }) {
    return AppointmentModel(
      doctor: doctor ?? this.doctor,
      date: date ?? this.date,
      consultationType: consultationType ?? this.consultationType,
    );
  }
}

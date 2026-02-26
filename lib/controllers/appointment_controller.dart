import 'package:get/get.dart';
import '../models/appointment_model.dart';
import '../models/doctor_model.dart';

class AppointmentController extends GetxController {
  var appointments = <AppointmentModel>[].obs;

  final doctors = [
    DoctorModel(name: "Dr. Pérez", specialty: "Cardiología"),
    DoctorModel(name: "Dra. Gómez", specialty: "Dermatología"),
    DoctorModel(name: "Dr. Ramírez", specialty: "Pediatría"),
  ];

  void bookAppointment(
    DoctorModel doctor,
    String date,
    String consultationType,
  ) {
    appointments.add(
      AppointmentModel(
        doctor: doctor,
        date: date,
        consultationType: consultationType,
      ),
    );
  }

  void cancelAppointment(AppointmentModel appointment) {
    appointments.remove(appointment);
  }

  void updateAppointment(
    AppointmentModel oldAppointment, {
    DoctorModel? doctor,
    String? date,
    String? consultationType,
  }) {
    final idx = appointments.indexOf(oldAppointment);
    if (idx == -1) return;
    final updated = oldAppointment.copyWith(
      doctor: doctor,
      date: date,
      consultationType: consultationType,
    );
    appointments[idx] = updated;
  }
}

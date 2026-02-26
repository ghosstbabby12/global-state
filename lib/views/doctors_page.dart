import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/appointment_controller.dart';

class DoctorsPage extends StatelessWidget {
  DoctorsPage({super.key});

  final controller = Get.find<AppointmentController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Doctores Disponibles")),
      body: ListView.builder(
        itemCount: controller.doctors.length,
        itemBuilder: (_, index) {
          final doctor = controller.doctors[index];
          return ListTile(
            title: Text(doctor.name),
            subtitle: Text(doctor.specialty),
            trailing: ElevatedButton(
              onPressed: () {
                controller.bookAppointment(
                  doctor,
                  "2026-02-25",
                  "Consulta General",
                );
                Get.snackbar("Éxito", "Cita agendada");
              },
              child: Text("Reservar"),
            ),
          );
        },
      ),
    );
  }
}

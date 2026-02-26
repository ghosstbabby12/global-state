import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/appointment_controller.dart';
import 'add_appointment_sheet.dart';

class AppointmentsPage extends StatelessWidget {
  AppointmentsPage({super.key});

  final controller = Get.find<AppointmentController>();

  void _showDetails(BuildContext context, int index) {
    final appointment = controller.appointments[index];

    Get.dialog(
      AlertDialog(
        title: Text('Detalles de la cita'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Doctor: ${appointment.doctor.name} (${appointment.doctor.specialty})',
            ),
            SizedBox(height: 8),
            Text('Fecha: ${appointment.date}'),
            SizedBox(height: 8),
            Text('Tipo: ${appointment.consultationType}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () async {
              // Open edit sheet prefilled
              Get.back();
              final result = await Get.bottomSheet<FormResult?>(
                AddAppointmentSheet(
                  controller: controller,
                  initial: FormResult(
                    doctor: appointment.doctor,
                    date: appointment.date,
                    type: appointment.consultationType,
                  ),
                ),
                isScrollControlled: true,
              );
              if (result != null) {
                controller.updateAppointment(
                  appointment,
                  doctor: result.doctor,
                  date: result.date,
                  consultationType: result.type,
                );
                Get.snackbar(
                  'Actualizado',
                  'Cita actualizada',
                  snackPosition: SnackPosition.BOTTOM,
                );
              }
            },
            child: Text('Editar'),
          ),
          TextButton(
            onPressed: () {
              // Assign a different doctor
              Get.back();
              Get.bottomSheet(
                Container(
                  color: Theme.of(context).canvasColor,
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: controller.doctors.length,
                    itemBuilder: (_, dIndex) {
                      final doc = controller.doctors[dIndex];
                      return ListTile(
                        title: Text(doc.name),
                        subtitle: Text(doc.specialty),
                        onTap: () {
                          controller.updateAppointment(
                            appointment,
                            doctor: doc,
                          );
                          Get.back();
                          Get.snackbar(
                            'Asignado',
                            'Doctor asignado: ${doc.name}',
                          );
                        },
                      );
                    },
                  ),
                ),
              );
            },
            child: Text('Asignar doctor'),
          ),
          TextButton(
            onPressed: () {
              // Change consultation type
              Get.back();
              Get.dialog(
                SimpleDialog(
                  title: Text('Seleccionar tipo'),
                  children: ['Consulta General', 'Teleconsulta', 'Urgencia']
                      .map(
                        (t) => SimpleDialogOption(
                          child: Text(t),
                          onPressed: () {
                            controller.updateAppointment(
                              appointment,
                              consultationType: t,
                            );
                            Get.back();
                            Get.snackbar('Actualizado', 'Tipo: $t');
                          },
                        ),
                      )
                      .toList(),
                ),
              );
            },
            child: Text('Cambiar tipo'),
          ),
          TextButton(
            onPressed: () {
              controller.cancelAppointment(appointment);
              Get.back();
            },
            child: Text('Eliminar', style: TextStyle(color: Colors.red)),
          ),
          TextButton(onPressed: () => Get.back(), child: Text('Cerrar')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Mis Citas")),
      body: Obx(
        () => ListView.builder(
          itemCount: controller.appointments.length,
          itemBuilder: (_, index) {
            final appointment = controller.appointments[index];
            return Card(
              child: ListTile(
                title: Text(appointment.doctor.name),
                subtitle: Text(
                  "Fecha: ${appointment.date} — Tipo: ${appointment.consultationType}",
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: Icon(Icons.info_outline),
                      onPressed: () => _showDetails(context, index),
                    ),
                    IconButton(
                      icon: Icon(Icons.delete, color: Colors.red),
                      onPressed: () =>
                          controller.cancelAppointment(appointment),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

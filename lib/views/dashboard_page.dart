import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../controllers/appointment_controller.dart';
import 'calendar_page.dart';
import 'add_appointment_sheet.dart';

class DashboardPage extends StatelessWidget {
  DashboardPage({super.key});

  final AuthController auth = Get.find();
  final AppointmentController appointmentController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard"),
        actions: [
          IconButton(
            icon: Icon(Get.isDarkMode ? Icons.dark_mode : Icons.light_mode),
            onPressed: () {
              final next = Get.isDarkMode ? ThemeMode.light : ThemeMode.dark;
              Get.changeThemeMode(next);
            },
          ),
          IconButton(
            icon: Icon(Icons.calendar_today),
            onPressed: () => Get.to(CalendarPage()),
          ),
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              auth.logout();
              Get.offAllNamed('/');
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () async {
          // Open add appointment sheet
          final selected = await Get.bottomSheet<FormResult?>(
            AddAppointmentSheet(controller: appointmentController),
            isScrollControlled: true,
          );
          if (selected != null) {
            appointmentController.bookAppointment(
              selected.doctor,
              selected.date,
              selected.type,
            );
            Get.snackbar(
              'Cita',
              'Cita creada para ${selected.date}',
              snackPosition: SnackPosition.BOTTOM,
            );
          }
        },
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(
              () => Text(
                "Hola ${auth.user.value?.name ?? ""}",
                style: TextStyle(fontSize: 20),
              ),
            ),
            SizedBox(height: 20),
            Text(
              "Citas próximas",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Expanded(
              child: Obx(
                () => ListView.builder(
                  itemCount: appointmentController.appointments.length,
                  itemBuilder: (_, index) {
                    final appointment =
                        appointmentController.appointments[index];
                    return Card(
                      child: ListTile(
                        leading: Icon(Icons.medical_services),
                        title: Text(appointment.doctor.name),
                        subtitle: Text("Fecha: ${appointment.date}"),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

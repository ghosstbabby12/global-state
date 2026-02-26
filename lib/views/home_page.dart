import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import 'doctors_page.dart';
import 'appointments_page.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final AuthController auth = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(() => Text("Bienvenido ${auth.user.value?.name ?? ""}")),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ElevatedButton(
            onPressed: () => Get.to(DoctorsPage()),
            child: Text("Ver Doctores"),
          ),
          ElevatedButton(
            onPressed: () => Get.to(AppointmentsPage()),
            child: Text("Mis Citas"),
          ),
        ],
      ),
    );
  }
}

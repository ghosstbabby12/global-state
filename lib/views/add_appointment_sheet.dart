import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/appointment_controller.dart';
import '../models/doctor_model.dart';

class FormResult {
  final DoctorModel doctor;
  final String date;
  final String type;

  FormResult({required this.doctor, required this.date, required this.type});
}

class AddAppointmentSheet extends StatefulWidget {
  final AppointmentController controller;
  final FormResult? initial;

  const AddAppointmentSheet({
    super.key,
    required this.controller,
    this.initial,
  });

  @override
  State<AddAppointmentSheet> createState() => _AddAppointmentSheetState();
}

class _AddAppointmentSheetState extends State<AddAppointmentSheet> {
  DoctorModel? _selectedDoctor;
  String _selectedType = 'Consulta General';
  DateTime _selectedDate = DateTime.now();

  Future<void> _pickDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now().subtract(Duration(days: 365)),
      lastDate: DateTime.now().add(Duration(days: 365 * 2)),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  @override
  void initState() {
    super.initState();
    if (widget.controller.doctors.isNotEmpty) {
      _selectedDoctor = widget.controller.doctors.first;
    }
    // If editing, preload values
    if (widget.initial != null) {
      _selectedDoctor = widget.initial!.doctor;
      _selectedType = widget.initial!.type;
      try {
        _selectedDate = DateTime.parse(widget.initial!.date);
      } catch (_) {
        // keep current date if parsing fails
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final types = ['Consulta General', 'Teleconsulta', 'Urgencia'];
    return SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom + 16,
          left: 16,
          right: 16,
          top: 16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Agregar Cita', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            const Text(
              'Elige una opción para agendar tu cita',
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<DoctorModel>(
              initialValue: _selectedDoctor,
              items: widget.controller.doctors
                  .map(
                    (d) => DropdownMenuItem(
                      value: d,
                      child: Text('${d.name} — ${d.specialty}'),
                    ),
                  )
                  .toList(),
              onChanged: (v) => setState(() => _selectedDoctor = v),
              decoration: InputDecoration(labelText: 'Doctor'),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _selectedType,
              items: types
                  .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _selectedType = v);
              },
              decoration: InputDecoration(labelText: 'Tipo de consulta'),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Fecha: ${_selectedDate.toLocal().toString().split(' ')[0]}',
                  ),
                ),
                TextButton(
                  onPressed: () => _pickDate(context),
                  child: Text('Seleccionar'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _selectedDoctor == null
                    ? null
                    : () {
                        final formatted = _selectedDate
                            .toLocal()
                            .toString()
                            .split(' ')[0];
                        final result = FormResult(
                          doctor: _selectedDoctor!,
                          date: formatted,
                          type: _selectedType,
                        );
                        Get.back(result: result);
                      },
                child: Text('Crear cita'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

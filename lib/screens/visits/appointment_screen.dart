import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../theme/app_colors.dart';
import '../../widgets/glass_card.dart';

class AppointmentScreen extends StatefulWidget {
  const AppointmentScreen({super.key});

  @override
  State<AppointmentScreen> createState() => _AppointmentScreenState();
}

class _AppointmentScreenState extends State<AppointmentScreen> {
  String _specialty = 'Cardiology';
  String _doctor = 'Dr. Amira Fouad';
  String _time = '9:00 AM';
  DateTime? _date;

  static const _specialties = ['Cardiology', 'General Medicine', 'Neurology', 'Orthopedics'];
  static const _doctors = ['Dr. Amira Fouad', 'Dr. Hassan Saad', 'Any Available Doctor'];
  static const _times = ['9:00 AM', '11:00 AM', '2:00 PM', '4:00 PM', '5:00 PM'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reserve Appointment'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => context.go('/main?tab=1'),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // Specialty
            _FieldLabel('Specialty'),
            DropdownButtonFormField<String>(
              value: _specialty,
              decoration: const InputDecoration(),
              items: _specialties.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
              onChanged: (v) => setState(() => _specialty = v ?? _specialty),
            ),
            const SizedBox(height: 16),

            // Doctor
            _FieldLabel('Doctor'),
            DropdownButtonFormField<String>(
              value: _doctor,
              decoration: const InputDecoration(),
              items: _doctors.map((d) => DropdownMenuItem(value: d, child: Text(d))).toList(),
              onChanged: (v) => setState(() => _doctor = v ?? _doctor),
            ),
            const SizedBox(height: 16),

            // Date
            _FieldLabel('Preferred Date'),
            GestureDetector(
              onTap: () async {
                final d = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now().add(const Duration(days: 1)),
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 90)),
                  builder: (ctx, child) => Theme(
                    data: Theme.of(ctx).copyWith(
                      colorScheme: const ColorScheme.light(primary: AppColors.primary),
                    ),
                    child: child!,
                  ),
                );
                if (d != null) setState(() => _date = d);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: AppColors.surfaceAlt,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE5E7EB)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.calendar_today_outlined, color: AppColors.textHint, size: 18),
                    const SizedBox(width: 10),
                    Text(
                      _date != null
                          ? '${_date!.day}/${_date!.month}/${_date!.year}'
                          : 'Select date',
                      style: TextStyle(
                        color: _date != null ? AppColors.textPrimary : AppColors.textHint,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Time
            _FieldLabel('Preferred Time'),
            Wrap(
              spacing: 10, runSpacing: 10,
              children: _times.map((t) => GestureDetector(
                onTap: () => setState(() => _time = t),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    color: _time == t ? AppColors.primary : Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: _time == t ? AppColors.primary : const Color(0xFFE5E7EB),
                    ),
                  ),
                  child: Text(t,
                      style: TextStyle(
                        fontSize: 13, fontWeight: FontWeight.w600,
                        color: _time == t ? Colors.white : AppColors.textPrimary,
                      )),
                ),
              )).toList(),
            ),
            const SizedBox(height: 16),

            // Notes
            _FieldLabel('Notes (optional)'),
            const TextField(
              maxLines: 3,
              decoration: InputDecoration(hintText: 'Any specific concerns or requests…'),
            ),
            const SizedBox(height: 28),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (_date == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Please select a date')),
                    );
                    return;
                  }
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text('Appointment Booked!'),
                      content: Text(
                        '$_specialty with $_doctor\n${_date!.day}/${_date!.month}/${_date!.year} at $_time',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                            context.go('/main?tab=1');
                          },
                          child: const Text('OK'),
                        ),
                      ],
                    ),
                  );
                },
                child: const Text('Book Appointment'),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String label;
  const _FieldLabel(this.label);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
    );
  }
}

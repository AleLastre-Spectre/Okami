
import 'package:flutter/material.dart';
import 'package:okami/models/workout_session_model.dart';
import 'package:okami/widgets/app_widgets.dart';

class RoutineSessionSummary extends StatelessWidget {
  final WorkOutSession record;
  const RoutineSessionSummary({super.key, required this.record});

    //Formatear segundos
  String _formatDuration(int seconds) {
    final minutes = seconds ~/ 60;
    if (minutes < 60) return '$minutes min';
    final hours = minutes ~/ 60;
    final mins = minutes % 60;
    return '${hours}h ${mins}min';
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            children: [
              const Spacer(),

              Text(
                'Workout Complete!',
                style: Theme.of(context).textTheme.displayMedium,
              ),

              const SizedBox(height: 12),

              Card(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    children: [

                      BuildStatRow(
                        icon: Icons.timer_outlined,
                        label: 'Total Routine Session duration',
                        value: _formatDuration(record.totalDurationMinutes),
                      ),

                      const Divider(height: 14),

                      BuildStatRow(
                        icon: Icons.hourglass_bottom,
                        label: 'Done',
                        value: record.completed.toString(),
                      ),

                    ],
                  ),
                ),
              ),

              Spacer(),

              SizedBox(
                width: double.infinity,
                child:  FilledButton(
                  onPressed: () {
                    Navigator.popUntil(context, (route) => route.isFirst);
                  },
                  child: const Padding(
                    padding: EdgeInsetsGeometry.symmetric(vertical: 14),
                    child: Text('Back to Body'),
                  ),
                ),
              ),

            ],
          ),
        )
      ),
    );
  }
}
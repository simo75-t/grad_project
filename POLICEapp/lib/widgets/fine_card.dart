import 'package:flutter/material.dart';
import '../models/fine.dart';

class FineCard extends StatelessWidget {
  final Fine fine;
  final VoidCallback? onTap; // 👈 NEW

  const FineCard({
    super.key,
    required this.fine,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Card(
      child: ListTile(
        onTap: onTap, // 👈 NEW
        leading: CircleAvatar(
          radius: 22,
          backgroundColor: scheme.primary.withOpacity(0.2),
          child: Icon(
            Icons.local_police,
            color: scheme.secondary,
          ),
        ),
        title: Text(
          fine.plate,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Violation: ${fine.violation}'),
              Text('Place: ${fine.place}'),
              const SizedBox(height: 4),
              Text(
                formatDateTime(fine.dateTime),
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade400,
                ),
              ),
            ],
          ),
        ),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}

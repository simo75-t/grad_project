import 'package:flutter/material.dart';
import '../../models/fine.dart';
import '../../widgets/fine_card.dart';
import '../profile/profile_page.dart';
import 'add_fine_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Fine> _allFines = [];

  List<Fine> get _todayFines {
    final now = DateTime.now();
    return _allFines.where((f) => isSameDate(f.dateTime, now)).toList();
  }

  Future<void> _openAddFine() async {
    final result = await Navigator.of(context).push<Fine>(
      MaterialPageRoute(builder: (_) => const AddFinePage()),
    );

    if (result != null) {
      setState(() {
        _allFines.add(result);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final today = DateTime.now();
    final todayLabel =
        '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        leading: const Icon(Icons.shield),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const ProfilePage()),
              );
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top stats card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: LinearGradient(
                  colors: [
                    scheme.primary.withOpacity(0.9),
                    const Color(0xFF000000),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: const [
                  BoxShadow(
                    blurRadius: 18,
                    offset: Offset(0, 12),
                    color: Colors.black54,
                  )
                ],
              ),
              child: Row(
                children: [
                  const Icon(Icons.summarize, size: 32),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Today: $todayLabel',
                          style: TextStyle(
                            color: Colors.grey.shade200,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${_todayFines.length} fines registered',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Tap the button below to register a new fine.',
                          style: TextStyle(
                            color: Colors.grey.shade300,
                            fontSize: 13,
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            Text(
              'Today\'s History',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),

            Expanded(
              child: _todayFines.isEmpty
                  ? Center(
                      child: Text(
                        'No fines recorded today.',
                        style: TextStyle(color: Colors.grey.shade500),
                      ),
                    )
                  : ListView.builder(
                      itemCount: _todayFines.length,
                      itemBuilder: (_, index) {
                        final fine = _todayFines[index];
                        return FineCard(
                          fine: fine,
                          onTap: () => _openFineDetails(fine), // 👈 NEW
                        );
                      },
                    ),
            ),
          ],
        ),
      ),

      // HOT bottom button
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 6, 16, 12),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.add_road),
              label: const Text('Register a Fine'),
              onPressed: _openAddFine,
            ),
          ),
        ),
      ),
    );
  }

  void _openFineDetails(Fine fine) {
    final scheme = Theme.of(context).colorScheme;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return DraggableScrollableSheet(
          maxChildSize: 0.8,
          initialChildSize: 0.55,
          minChildSize: 0.4,
          builder: (context, scrollController) {
            return Container(
              decoration: BoxDecoration(
                color: const Color(0xFF101424),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
                border: Border.all(color: Colors.white10),
                boxShadow: const [
                  BoxShadow(
                    blurRadius: 20,
                    color: Colors.black87,
                    offset: Offset(0, -8),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const SizedBox(height: 8),
                  Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade700,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Header like the card
                  ListTile(
                    leading: CircleAvatar(
                      radius: 26,
                      backgroundColor: scheme.primary.withOpacity(0.2),
                      child: Icon(
                        Icons.local_police,
                        color: scheme.secondary,
                      ),
                    ),
                    title: Text(
                      fine.plate,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.2,
                      ),
                    ),
                    subtitle: Text(
                      formatDateTime(fine.dateTime),
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade400,
                      ),
                    ),
                  ),
                  const Divider(height: 1),

                  // Details
                  Expanded(
                    child: SingleChildScrollView(
                      controller: scrollController,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 16,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _DetailRow(
                            label: 'Violation',
                            value: fine.violation,
                          ),
                          const SizedBox(height: 12),
                          _DetailRow(
                            label: 'Place',
                            value: fine.place,
                          ),
                          const SizedBox(height: 12),
                          _DetailRow(
                            label: 'Date & Time',
                            value: formatDateTime(fine.dateTime),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // "Request to edit" button
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                    child: SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        icon: const Icon(Icons.edit_outlined),
                        label: const Text('Request edit of this fine'),
                        onPressed: () {
                          // For now, just close and show a message (no backend).
                          Navigator.of(context).pop();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Edit request sent (demo only, no backend yet).',
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 90,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey.shade400,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

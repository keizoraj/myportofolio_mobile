import 'package:flutter/material.dart';
import 'package:myportofolio_mobile/models/education.dart';

class EducationDetailScreen extends StatelessWidget {
  const EducationDetailScreen({super.key, required this.education});

  final Education education;

  String _formatDate(String? value) {
    if (value == null || value.isEmpty) return '-';

    final date = DateTime.tryParse(value);
    if (date == null) return value;

    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final endDate = education.isOngoing
        ? 'Sekarang'
        : _formatDate(education.endedAt);

    return Scaffold(
      appBar: AppBar(title: const Text('Education Detail')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Icon(Icons.school, size: 56),
          const SizedBox(height: 16),
          Text(
            education.institution,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 24),
          _DetailRow(label: 'Degree', value: education.degree),
          _DetailRow(
            label: 'Description / Major',
            value: education.description,
          ),
          _DetailRow(
            label: 'Start Date',
            value: _formatDate(education.startedAt),
          ),
          _DetailRow(label: 'End Date', value: endDate),
          _DetailRow(
            label: 'Status',
            value: education.isOngoing ? 'Sedang berlangsung' : 'Selesai',
          ),
          _DetailRow(
            label: 'Star Count',
            value: education.starCount.toString(),
          ),
          _DetailRow(
            label: 'Starred By',
            value: education.starredByNames.isEmpty
                ? '-'
                : education.starredByNames,
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(value),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class ScanResultsPage extends StatefulWidget {
  const ScanResultsPage({super.key});

  @override
  State<ScanResultsPage> createState() => _ScanResultsPageState();
}

class _ScanResultsPageState extends State<ScanResultsPage> {
  final List<Map<String, dynamic>> scanResults = const [
    {
      'name': 'Jared Concengco',
      'id': '0001',
      'results': ['2025-08-07: Acne', '2025-07-30: Eczema'],
    },
    {
      'name': 'Renz Ami',
      'id': '0002',
      'results': ['2025-08-06: Psoriasis'],
    },
    {
      'name': 'Rechelle Cabaltera',
      'id': '0003',
      'results': ['2025-08-03: Rosacea', '2025-07-28: Dermatitis'],
    },
  ];

  String searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    // Filter users based on search query
    final filteredResults = scanResults.where((user) {
      final name = user['name'].toLowerCase();
      final id = user['id'].toLowerCase();
      return name.contains(searchQuery.toLowerCase()) ||
          id.contains(searchQuery.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Scan Results & History 🔍'),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Search bar
            TextField(
              decoration: InputDecoration(
                hintText: 'Search by name or ID',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),
            const SizedBox(height: 16),
            // Scan results list
            Expanded(
              child: filteredResults.isEmpty
                  ? const Center(
                      child: Text(
                        'No users found.',
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    )
                  : ListView.builder(
                      itemCount: filteredResults.length,
                      itemBuilder: (context, index) {
                        final user = filteredResults[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 3,
                          child: ExpansionTile(
                            leading: const Icon(Icons.history,
                                color: Colors.teal),
                            title: Text(
                              user['name'],
                              style: TextStyle(
                                fontSize: screenWidth * 0.045,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text(
                              'User ID: ${user['id']}',
                              style: TextStyle(
                                fontSize: screenWidth * 0.035,
                                color: Colors.grey[700],
                              ),
                            ),
                            children: (user['results'] as List<String>)
                                .map((result) => ListTile(
                                      leading: const Icon(
                                          Icons.medical_services,
                                          color: Colors.teal),
                                      title: Text(
                                        result,
                                        style: TextStyle(
                                          fontSize: screenWidth * 0.04,
                                        ),
                                      ),
                                    ))
                                .toList(),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

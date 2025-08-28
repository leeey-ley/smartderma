import 'package:flutter/material.dart';

class DiseaseInformationPage extends StatelessWidget {
  const DiseaseInformationPage({super.key});

  final List<Map<String, String>> diseases = const [
    {'name': 'Acne', 'details': 'Common skin condition causing pimples.'},
    {'name': 'Eczema', 'details': 'Inflammatory skin condition.'},
    {'name': 'Psoriasis', 'details': 'Autoimmune skin disease.'},
    {'name': 'Rosacea', 'details': 'Facial redness and swelling.'},
    {'name': 'Dermatitis', 'details': 'General skin inflammation.'},
  ];

  @override
  Widget build(BuildContext context) {

    return LayoutBuilder(
      builder: (context, constraints) {
        bool isWide = constraints.maxWidth > 600; // ✅ Tablet/web breakpoint

        return Scaffold(
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Disease Information 🧪',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 20),

                // 🔹 Switch between ListView (mobile) and GridView (tablet/web)
                Expanded(
                  child: isWide
                      ? GridView.builder(
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                            childAspectRatio: 3,
                          ),
                          itemCount: diseases.length,
                          itemBuilder: (context, index) {
                            final disease = diseases[index];
                            return _buildDiseaseCard(disease);
                          },
                        )
                      : ListView.builder(
                          itemCount: diseases.length,
                          itemBuilder: (context, index) {
                            final disease = diseases[index];
                            return _buildDiseaseCard(disease);
                          },
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDiseaseCard(Map<String, String> disease) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 3,
      child: ListTile(
        leading: const Icon(Icons.medical_services, color: Colors.teal),
        title: Text(disease['name'] ?? ''),
        subtitle: Text(disease['details'] ?? ''),
      ),
    );
  }
}

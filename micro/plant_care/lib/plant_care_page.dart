import 'package:flutter/material.dart';
import 'plant_analysis_page.dart';

class PlantCarePage extends StatelessWidget {
  const PlantCarePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Plant Care'),
        backgroundColor: Colors.green,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.green, Colors.lightGreen],
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              margin: const EdgeInsets.only(bottom: 16),
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const PlantAnalysisPage(),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.camera_alt,
                        size: 48,
                        color: Colors.green,
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Analyze Your Plant',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Take or upload a photo to get care recommendations',
                        style: TextStyle(
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            _buildCareCard(
              'Watering Tips',
              'Learn proper watering techniques for different plants',
              Icons.water_drop,
            ),
            _buildCareCard(
              'Sunlight Requirements',
              'Understanding light needs for healthy growth',
              Icons.wb_sunny,
            ),
            _buildCareCard(
              'Fertilizing Guide',
              'When and how to fertilize your plants',
              Icons.eco,
            ),
            _buildCareCard(
              'Pest Control',
              'Identifying and treating common plant pests',
              Icons.bug_report,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCareCard(String title, String description, IconData icon) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 4,
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Icon(icon, size: 40, color: Colors.green),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          description,
          style: const TextStyle(fontSize: 14),
        ),
        trailing: const Icon(Icons.arrow_forward_ios),
      ),
    );
  }
} 
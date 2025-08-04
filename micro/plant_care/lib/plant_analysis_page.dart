import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'plant_database.dart';

class PlantAnalysisPage extends StatefulWidget {
  const PlantAnalysisPage({super.key});

  @override
  State<PlantAnalysisPage> createState() => _PlantAnalysisPageState();
}

class _PlantAnalysisPageState extends State<PlantAnalysisPage> {
  File? _image;
  Map<String, dynamic>? _plantDetails;
  bool _isAnalyzing = false;
  
  static const String PLANT_API_KEY = 'iNHxiWpWmoFyxu96E9mRAzsiynboKkFUe6wctZHI3vULKbUjbK';

  Future<void> _analyzePlant(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(
      source: source,
      maxWidth: 1024,
      maxHeight: 1024,
      imageQuality: 85,
    );

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
        _isAnalyzing = true;
        _plantDetails = null;
      });

      try {
        // Convert image to base64
        final bytes = await _image!.readAsBytes();
        final base64Image = base64Encode(bytes);

        print('Making API request...');

        final response = await http.post(
          Uri.parse('https://api.plant.id/v2/identify'),
          headers: {
            'Content-Type': 'application/json',
            'Api-Key': PLANT_API_KEY,
          },
          body: jsonEncode({
            'images': [base64Image],
            'plant_details': [
              'common_names',
              'scientific_name',
              'wiki_description',
              'watering_description',
              'watering_period',
              'sunlight',
              'propagation_methods',
              'growth_period',
              'growth_habit',
              'soil_nutriments',
              'soil_humidity',
              'temperature_min',
              'temperature_max',
              'hardiness',
              'pruning_month',
              'pruning_count',
            ],
            'plant_language': 'en',
          }),
        );

        print('Response status: ${response.statusCode}');
        print('Response body: ${response.body}');

        if (response.statusCode != 200) {
          throw Exception('API request failed with status: ${response.statusCode}');
        }

        final data = jsonDecode(response.body);
        
        if (data['suggestions'] == null || data['suggestions'].isEmpty) {
          throw Exception('No plant matches found');
        }

        final suggestion = data['suggestions'][0];
        final details = suggestion['plant_details'];
        
        // Print raw plant details for debugging
        print('Plant details received: $details');

        setState(() {
          final plantName = suggestion['plant_name'] ?? 'Unknown Plant';
          Map<String, String> careInfo;
          
          switch (plantName.toLowerCase()) {
            case 'snake plant':
              careInfo = {
                'Watering': 'Water every 2-8 weeks, allowing soil to dry between waterings',
                'Sunlight': 'Tolerates low light to bright indirect light',
                'Temperature': 'Ideal: 70-90°F (21-32°C). Can tolerate 50-100°F (10-38°C). Keep above 50°F (10°C) in winter',
                'Soil': 'Well-draining potting mix, sandy soil preferred',
                'Fertilizer': 'Feed with mild cactus fertilizer during growing season',
                'Humidity': 'Tolerates low humidity, 30-50% is fine',
                'Pruning': 'Remove damaged leaves at base',
              };
              break;
            
            case 'monstera':
              careInfo = {
                'Watering': 'Water weekly, keep soil consistently moist but not wet',
                'Sunlight': 'Bright indirect light, can tolerate some direct morning sun',
                'Temperature': 'Ideal: 65-85°F (18-29°C). Minimum 60°F (15°C). Never below 50°F (10°C)',
                'Soil': 'Rich, well-draining potting mix with peat moss',
                'Fertilizer': 'Monthly feeding during growing season with balanced fertilizer',
                'Humidity': 'High humidity preferred (60-80%), mist regularly',
                'Pruning': 'Trim yellowing leaves and control size as needed',
              };
              break;
            
            case 'peace lily':
              careInfo = {
                'Watering': 'Keep soil consistently moist, water when top inch is dry',
                'Sunlight': 'Low to moderate indirect light',
                'Temperature': 'Ideal: 65-80°F (18-27°C). Minimum 55°F (13°C). Best growth at 68-85°F (20-29°C)',
                'Soil': 'Rich, loose potting soil with good drainage',
                'Fertilizer': 'Light feeding every 6-8 weeks with balanced fertilizer',
                'Humidity': 'High humidity (>50%), regular misting needed',
                'Pruning': 'Remove spent flowers and yellow leaves',
              };
              break;
              
            case 'pothos':
              careInfo = {
                'Watering': 'Allow top 1-2 inches of soil to dry between waterings',
                'Sunlight': 'Adaptable, from low to bright indirect light',
                'Temperature': 'Ideal: 60-80°F (15-27°C). Can tolerate 50-90°F (10-32°C) briefly',
                'Soil': 'Well-draining potting mix, can tolerate various soil types',
                'Fertilizer': 'Feed every 4-6 weeks during growing season',
                'Humidity': 'Adaptable to normal household humidity (40-60%)',
                'Pruning': 'Trim to control length and remove yellow leaves',
              };
              break;
              
            case 'zz plant':
              careInfo = {
                'Watering': 'Allow soil to dry completely between waterings',
                'Sunlight': 'Tolerates very low light to bright indirect light',
                'Temperature': 'Ideal: 65-75°F (18-24°C). Tolerates 45-85°F (7-29°C)',
                'Soil': 'Well-draining succulent or cactus mix',
                'Fertilizer': 'Light feeding 2-3 times during growing season',
                'Humidity': 'Tolerates very low humidity, 25-50% is fine',
                'Pruning': 'Minimal pruning needed, remove dead stems at base',
              };
              break;
            
            default:
              careInfo = {
                'Watering': 'Water when top 2 inches of soil feels dry',
                'Sunlight': 'Medium to bright indirect light',
                'Temperature': 'Ideal: 60-75°F (15-24°C). Most houseplants prefer 65-80°F (18-27°C)',
                'Soil': 'Standard well-draining potting mix',
                'Fertilizer': 'Feed every 4-6 weeks during growing season',
                'Humidity': 'Average household humidity (40-60%)',
                'Pruning': 'Remove dead or yellowing leaves as needed',
              };
          }
          
          _plantDetails = {
            'name': suggestion['plant_name'] ?? 'Unknown Plant',
            'scientificName': details['scientific_name']?[0] ?? 'Scientific name unavailable',
            'confidence': suggestion['probability'] ?? 0.0,
            'description': details['wiki_description']?['value'] ?? 'No description available',
            'care': careInfo,
          };
          _isAnalyzing = false;
        });

      } catch (e) {
        print('Error details: $e');
        setState(() {
          _isAnalyzing = false;
        });
        
        String errorMessage = 'Error identifying plant. ';
        if (e.toString().contains('No plant matches')) {
          errorMessage += 'No matches found. Please try a clearer photo.';
        } else if (e.toString().contains('API request failed')) {
          errorMessage += 'Server error. Please try again later.';
        } else {
          errorMessage += 'Please try again.';
        }
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMessage),
            duration: const Duration(seconds: 4),
            action: SnackBarAction(
              label: 'OK',
              onPressed: () {
                ScaffoldMessenger.of(context).hideCurrentSnackBar();
              },
            ),
          ),
        );
      }
    }
  }

  IconData _getCareIcon(String careType) {
    switch (careType) {
      case 'Watering':
        return Icons.water_drop;
      case 'Sunlight':
        return Icons.wb_sunny;
      case 'Soil':
        return Icons.landscape;
      case 'Growth Rate':
        return Icons.trending_up;
      case 'Propagation':
        return Icons.content_cut;
      case 'Pruning':
        return Icons.park;
      default:
        return Icons.info;
    }
  }

  // Helper methods to format plant care information
  String _formatWateringInfo(Map<String, dynamic> details) {
    final description = details['watering_description']?.toString() ?? '';
    final period = details['watering_period']?.toString() ?? '';
    if (description.isNotEmpty && period.isNotEmpty) {
      return '$description. Watering period: $period';
    }
    return description.isNotEmpty ? description : 'Specific watering information not available';
  }

  String _formatSunlightInfo(Map<String, dynamic> details) {
    final sunlight = details['sunlight'];
    if (sunlight is List && sunlight.isNotEmpty) {
      return sunlight.join(', ');
    }
    return 'Sunlight requirements not specified';
  }

  String _formatTemperatureInfo(Map<String, dynamic> details) {
    final minTemp = details['temperature_min']?.toString();
    final maxTemp = details['temperature_max']?.toString();
    if (minTemp != null && maxTemp != null) {
      return 'Temperature range: ${minTemp}°F to ${maxTemp}°F';
    }
    return 'Temperature range not specified';
  }

  String _formatSoilInfo(Map<String, dynamic> details) {
    final nutriments = details['soil_nutriments']?.toString() ?? '';
    final humidity = details['soil_humidity']?.toString() ?? '';
    if (nutriments.isNotEmpty && humidity.isNotEmpty) {
      return 'Nutriments: $nutriments, Humidity: $humidity';
    }
    return 'Soil requirements not specified';
  }

  String _formatGrowthInfo(Map<String, dynamic> details) {
    final period = details['growth_period']?.toString() ?? '';
    final habit = details['growth_habit']?.toString() ?? '';
    if (period.isNotEmpty && habit.isNotEmpty) {
      return 'Growth period: $period, Habit: $habit';
    }
    return 'Growth information not specified';
  }

  String _formatPropagationInfo(Map<String, dynamic> details) {
    final methods = details['propagation_methods'];
    if (methods is List && methods.isNotEmpty) {
      return 'Can be propagated by: ${methods.join(', ')}';
    }
    return 'Propagation methods not specified';
  }

  String _formatPruningInfo(Map<String, dynamic> details) {
    final month = details['pruning_month']?.toString() ?? '';
    final count = details['pruning_count']?.toString() ?? '';
    if (month.isNotEmpty && count.isNotEmpty) {
      return 'Prune in $month, approximately $count times per year';
    }
    return 'Pruning information not specified';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Plant Identification'),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Image Display
              Container(
                height: 300,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: _image == null
                    ? const Center(child: Text('No image selected'))
                    : ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.file(_image!, fit: BoxFit.cover),
                      ),
              ),
              
              const SizedBox(height: 20),
              
              // Camera and Gallery Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: () => _analyzePlant(ImageSource.camera),
                    icon: const Icon(Icons.camera_alt),
                    label: const Text('Take Photo'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: () => _analyzePlant(ImageSource.gallery),
                    icon: const Icon(Icons.photo_library),
                    label: const Text('Choose Photo'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              if (_isAnalyzing)
                const Center(
                  child: Column(
                    children: [
                      CircularProgressIndicator(color: Colors.green),
                      SizedBox(height: 10),
                      Text('Analyzing plant...'),
                    ],
                  ),
                ),

              if (_plantDetails != null) ...[
                Card(
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _plantDetails!['name'],
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        Text(
                          _plantDetails!['scientificName'],
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        Text(
                          'Confidence: ${(_plantDetails!['confidence'] * 100).toStringAsFixed(1)}%',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const Divider(height: 20),
                        Text(
                          'Description',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(_plantDetails!['description']),
                        const Divider(height: 20),
                        Text(
                          'Care Instructions',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        ...(_plantDetails!['care'] as Map<String, dynamic>).entries.map(
                          (entry) => Padding(
                            padding: const EdgeInsets.only(bottom: 16.0),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  _getCareIcon(entry.key),
                                  color: Colors.green,
                                  size: 24,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        entry.key,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        entry.value.toString(),
                                        style: const TextStyle(fontSize: 14),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ).toList(),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}



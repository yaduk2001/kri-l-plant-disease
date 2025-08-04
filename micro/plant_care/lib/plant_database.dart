// Create a new file for the plant database
import 'dart:math';

class PlantCare {
  final String watering;
  final String sunlight;
  final String temperature;
  final String soil;
  final String fertilizer;
  final String humidity;
  final String pruning;

  PlantCare({
    required this.watering,
    required this.sunlight,
    required this.temperature,
    required this.soil,
    required this.fertilizer,
    required this.humidity,
    required this.pruning,
  });
}

class PlantDatabase {
  static final Map<String, PlantCare> plants = {
    'Rose': PlantCare(
      watering: 'Water deeply 2-3 times per week. Keep soil moist but not waterlogged',
      sunlight: '6 hours of direct sunlight daily',
      temperature: '60-70°F (16-21°C)',
      soil: 'Rich, well-draining soil with pH 6.0-6.5',
      fertilizer: 'Feed with balanced rose fertilizer every 4-6 weeks during growing season',
      humidity: 'Moderate humidity, 40-60%',
      pruning: 'Prune in early spring before new growth. Remove dead/damaged branches',
    ),
    'Orchid': PlantCare(
      watering: 'Water weekly, allow to dry slightly between waterings',
      sunlight: 'Bright indirect light, no direct sun',
      temperature: '65-80°F (18-27°C)',
      soil: 'Special orchid mix with good aeration',
      fertilizer: 'Weekly feeding with diluted orchid fertilizer during growing season',
      humidity: 'High humidity, 50-70%',
      pruning: 'Cut flower spike near base after blooming',
    ),
    'Snake Plant': PlantCare(
      watering: 'Water every 2-8 weeks, allow soil to dry completely',
      sunlight: 'Tolerates low to bright indirect light',
      temperature: '70-90°F (21-32°C)',
      soil: 'Well-draining succulent mix',
      fertilizer: 'Light feeding 2-3 times during growing season',
      humidity: 'Tolerates low humidity',
      pruning: 'Remove damaged leaves at base',
    ),
    'Peace Lily': PlantCare(
      watering: 'Keep soil consistently moist, water when top inch is dry',
      sunlight: 'Medium to low indirect light',
      temperature: '65-80°F (18-27°C)',
      soil: 'Rich, well-draining potting mix',
      fertilizer: 'Monthly during growing season with balanced fertilizer',
      humidity: 'High humidity, regular misting',
      pruning: 'Remove spent flowers and yellow leaves',
    ),
    'Monstera': PlantCare(
      watering: 'Water when top 2-3 inches of soil are dry',
      sunlight: 'Bright indirect light',
      temperature: '68-86°F (20-30°C)',
      soil: 'Well-draining, rich potting mix',
      fertilizer: 'Monthly feeding during growing season',
      humidity: 'High humidity, 60% or higher',
      pruning: 'Prune to control size and remove damaged leaves',
    ),
    'Pothos': PlantCare(
      watering: 'Water when top inch of soil is dry',
      sunlight: 'Medium to bright indirect light',
      temperature: '60-80°F (15-27°C)',
      soil: 'Well-draining potting mix',
      fertilizer: 'Monthly with balanced fertilizer during growing season',
      humidity: 'Average room humidity',
      pruning: 'Trim long vines to promote bushiness',
    ),
    'Spider Plant': PlantCare(
      watering: 'Keep soil lightly moist, not soggy',
      sunlight: 'Bright indirect light',
      temperature: '60-75°F (15-24°C)',
      soil: 'Well-draining potting mix',
      fertilizer: 'Light feeding every 2-3 months',
      humidity: 'Average to high humidity',
      pruning: 'Remove brown tips and spent plantlets',
    ),
    'Aloe Vera': PlantCare(
      watering: 'Water thoroughly but infrequently, allow to dry between waterings',
      sunlight: 'Bright indirect to direct light',
      temperature: '55-80°F (13-27°C)',
      soil: 'Cactus or succulent mix',
      fertilizer: 'Feed every 2-3 months during growing season',
      humidity: 'Low humidity tolerant',
      pruning: 'Remove dead or damaged leaves at base',
    ),
    'Fiddle Leaf Fig': PlantCare(
      watering: 'Water when top 2 inches of soil are dry',
      sunlight: 'Bright indirect light',
      temperature: '65-75°F (18-24°C)',
      soil: 'Well-draining, rich potting mix',
      fertilizer: 'Monthly feeding during growing season',
      humidity: 'High humidity, 60% or higher',
      pruning: 'Prune in spring to control height and shape',
    ),
    'ZZ Plant': PlantCare(
      watering: 'Allow soil to dry between waterings',
      sunlight: 'Low to bright indirect light',
      temperature: '65-75°F (18-24°C)',
      soil: 'Well-draining potting mix',
      fertilizer: 'Feed every 3-4 months',
      humidity: 'Tolerates low humidity',
      pruning: 'Remove dead or yellowing leaves',
    ),
    'Chinese Evergreen': PlantCare(
      watering: 'Keep soil consistently moist',
      sunlight: 'Low to medium indirect light',
      temperature: '65-75°F (18-24°C)',
      soil: 'Well-draining potting mix',
      fertilizer: 'Feed every 6-8 weeks during growing season',
      humidity: 'Moderate to high humidity',
      pruning: 'Remove old or yellowing leaves',
    ),
    'Rubber Plant': PlantCare(
      watering: 'Water when top soil is dry',
      sunlight: 'Bright indirect light',
      temperature: '60-75°F (15-24°C)',
      soil: 'Well-draining, rich potting mix',
      fertilizer: 'Monthly during growing season',
      humidity: 'Average room humidity',
      pruning: 'Prune in spring to control size',
    ),
    'Boston Fern': PlantCare(
      watering: 'Keep soil consistently moist',
      sunlight: 'Bright indirect light',
      temperature: '60-75°F (15-24°C)',
      soil: 'Rich, well-draining potting mix',
      fertilizer: 'Monthly with balanced fertilizer',
      humidity: 'High humidity, regular misting',
      pruning: 'Remove dead or yellowing fronds',
    ),
    'Philodendron': PlantCare(
      watering: 'Water when top inch of soil is dry',
      sunlight: 'Medium to bright indirect light',
      temperature: '65-80°F (18-27°C)',
      soil: 'Well-draining aroid mix',
      fertilizer: 'Monthly during growing season',
      humidity: 'Moderate to high humidity',
      pruning: 'Trim long vines to promote bushiness',
    ),
    'Calathea': PlantCare(
      watering: 'Keep soil consistently moist but not waterlogged',
      sunlight: 'Medium indirect light',
      temperature: '65-80°F (18-27°C)',
      soil: 'Rich, well-draining potting mix',
      fertilizer: 'Monthly during growing season',
      humidity: 'High humidity required',
      pruning: 'Remove damaged or yellowing leaves',
    ),
    // ... continuing in next response
  };

  static PlantCare getRandomCare() {
    final random = Random();
    final plantList = plants.values.toList();
    return plantList[random.nextInt(plantList.length)];
  }

  static PlantCare getCareInfo(String plantName) {
    // Normalize plant name for comparison
    final normalizedName = plantName.toLowerCase();
    
    // Try to find an exact match first
    for (var entry in plants.entries) {
      if (entry.key.toLowerCase() == normalizedName) {
        return entry.value;
      }
    }
    
    // If no exact match, look for partial matches
    for (var entry in plants.entries) {
      if (normalizedName.contains(entry.key.toLowerCase()) || 
          entry.key.toLowerCase().contains(normalizedName)) {
        return entry.value;
      }
    }
    
    // If no match found, return random care info
    return getRandomCare();
  }
} 
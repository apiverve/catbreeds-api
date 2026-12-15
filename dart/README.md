# Cat Breeds API - Dart/Flutter Client

Cat Breeds returns breed records by name or alternate name, or filtered by country of origin, size, coat type and lower-allergen status. Every plan gets the breed name, other names, origin, registry status, size, coat, wild ancestry and parent breeds. Paid plans add weight and lifespan ranges, temperament traits, 1-5 ratings for energy, grooming, shedding, voice and affection, the lower-allergen flag and a short description. Covers 94 breeds.

[![pub package](https://img.shields.io/pub/v/apiverve_catbreeds.svg)](https://pub.dev/packages/apiverve_catbreeds)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Cat Breeds API](https://apiverve.com/marketplace/catbreeds?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_catbreeds: ^1.2.8
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_catbreeds/apiverve_catbreeds.dart';

void main() async {
  final client = CatbreedsClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'name': 'maine coon',
      'breed': 'siamese',
      'origin': 'Thailand',
      'size': 'large',
      'coat': 'curly',
      'hypoallergenic': true
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "query": "maine coon",
    "totalMatches": 1,
    "count": 1,
    "breeds": [
      {
        "id": "cb_7arp4fmk",
        "name": "Maine Coon",
        "alternateNames": [
          "American longhair"
        ],
        "origin": [
          "United States"
        ],
        "registryStatus": "established",
        "size": "large",
        "coat": "long",
        "wildAncestors": [],
        "developedFrom": [],
        "weight": {
          "lowerLbs": 12,
          "upperLbs": 22
        },
        "lifeSpan": {
          "lowerYears": 10,
          "upperYears": 13
        },
        "traits": [
          "gentle",
          "friendly",
          "playful",
          "intelligent",
          "sociable"
        ],
        "energyLevel": 3,
        "groomingNeeds": 3,
        "sheddingLevel": 4,
        "vocalLevel": 3,
        "affectionLevel": 4,
        "hypoallergenic": false,
        "description": "One of the largest domestic breeds, with a shaggy water-resistant coat, tufted ears and a bushy tail, known as a sociable gentle giant."
      }
    ]
  }
}
```

## API Reference

- **API Home:** [Cat Breeds API](https://apiverve.com/marketplace/catbreeds?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/catbreeds](https://docs.apiverve.com/ref/catbreeds?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)

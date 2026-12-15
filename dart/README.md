# UUID Generator API - Dart/Flutter Client

UUID Generator is a UUID generator API that produces random version 4 UUIDs, or time-ordered version 7 UUIDs (RFC 9562), on demand. Request single IDs or batches in standard lowercase, uppercase, or strings without hyphens.

[![pub package](https://img.shields.io/pub/v/apiverve_uuidgenerator.svg)](https://pub.dev/packages/apiverve_uuidgenerator)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [UUID Generator API](https://apiverve.com/marketplace/uuidgenerator?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_uuidgenerator: ^1.2.8
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_uuidgenerator/apiverve_uuidgenerator.dart';

void main() async {
  final client = UuidgeneratorClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'count': 1,
      'version': 4,
      'format': 'default'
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
    "uuids": [
      "d33c14e5-f1cc-4b1d-a7fc-e21931f9e194",
      "7b6b640a-ff43-464f-948c-60f17edeee5e",
      "73f06bee-3297-4753-a8e7-5cc7284688e2",
      "d0e4238e-3f49-436e-b722-145ece5fc319",
      "77075cad-15cb-4d8e-ac7c-6fbab137e43f"
    ],
    "count": 5,
    "version": 4,
    "format": "default",
    "variant": "RFC 4122",
    "rfc": "RFC 9562"
  }
}
```

## API Reference

- **API Home:** [UUID Generator API](https://apiverve.com/marketplace/uuidgenerator?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/uuidgenerator](https://docs.apiverve.com/ref/uuidgenerator?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)

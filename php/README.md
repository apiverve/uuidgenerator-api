# UUID Generator API - PHP Package

UUID Generator is a UUID generator API that produces random version 4 UUIDs, or time-ordered version 7 UUIDs (RFC 9562), on demand. Request single IDs or batches in standard lowercase, uppercase, or strings without hyphens.

## Installation

Install via Composer:

```bash
composer require apiverve/uuidgenerator
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```php
<?php

require_once 'vendor/autoload.php';

use APIVerve\Uuidgenerator\Client;

// Initialize the client
$client = new Client('YOUR_API_KEY');

// Make a request
$response = $client->execute([
    'count' => 1,
    'version' => 4,
    'format' => 'default'
]);

// Print the response
print_r($response);
```


### Error Handling

```php
use APIVerve\Uuidgenerator\Client;
use APIVerve\Uuidgenerator\Exceptions\APIException;
use APIVerve\Uuidgenerator\Exceptions\ValidationException;

try {
    $response = $client->execute(['count' => 1, 'version' => 4, 'format' => 'default']);
    print_r($response['data']);
} catch (ValidationException $e) {
    echo "Validation error: " . implode(', ', $e->getErrors());
} catch (APIException $e) {
    echo "API error: " . $e->getMessage();
    echo "Status code: " . $e->getStatusCode();
}
```

### Debug Mode

```php
// Enable debug logging
$client = new Client(
    apiKey: 'YOUR_API_KEY',
    debug: true
);
```

## Example Response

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

## Requirements

- PHP 7.4 or higher
- Guzzle HTTP client

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/uuidgenerator?utm_source=packagist&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/uuidgenerator?utm_source=php&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/uuidgenerator?utm_source=php&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This package is available under the [MIT License](LICENSE).

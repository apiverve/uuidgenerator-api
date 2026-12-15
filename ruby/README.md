# UUID Generator API - Ruby Gem

UUID Generator is a UUID generator API that produces random version 4 UUIDs, or time-ordered version 7 UUIDs (RFC 9562), on demand. Request single IDs or batches in standard lowercase, uppercase, or strings without hyphens.

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'apiverve_uuidgenerator'
```

And then execute:

```bash
$ bundle install
```

Or install it yourself as:

```bash
$ gem install apiverve_uuidgenerator
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```ruby
require 'apiverve_uuidgenerator'

# Initialize the client
client = APIVerve::Uuidgenerator::Client.new(api_key: "YOUR_API_KEY")

# Make a request
response = client.execute({
  count: 1,
  version: 4,
  format: "default"
})

# Print the response
puts response
```


### Error Handling

```ruby
begin
  response = client.execute({ count: 1, version: 4, format: "default" })
  puts response["data"]
rescue APIVerve::Uuidgenerator::ValidationError => e
  puts "Validation error: #{e.errors.join(', ')}"
rescue APIVerve::Uuidgenerator::APIError => e
  puts "API error: #{e.message}"
  puts "Status code: #{e.status_code}"
end
```

### Debug Mode

```ruby
# Enable debug logging
client = APIVerve::Uuidgenerator::Client.new(
  api_key: "YOUR_API_KEY",
  debug: true
)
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

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/uuidgenerator?utm_source=rubygems&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/uuidgenerator?utm_source=ruby&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/uuidgenerator?utm_source=ruby&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This gem is available under the [MIT License](LICENSE).

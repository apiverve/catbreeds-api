# Cat Breeds API - Ruby Gem

Cat Breeds returns breed records by name or alternate name, or filtered by country of origin, size, coat type and lower-allergen status. Every plan gets the breed name, other names, origin, registry status, size, coat, wild ancestry and parent breeds. Paid plans add weight and lifespan ranges, temperament traits, 1-5 ratings for energy, grooming, shedding, voice and affection, the lower-allergen flag and a short description. Covers 94 breeds.

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'apiverve_catbreeds'
```

And then execute:

```bash
$ bundle install
```

Or install it yourself as:

```bash
$ gem install apiverve_catbreeds
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```ruby
require 'apiverve_catbreeds'

# Initialize the client
client = APIVerve::Catbreeds::Client.new(api_key: "YOUR_API_KEY")

# Make a request
response = client.execute({
  name: "maine coon",
  breed: "siamese",
  origin: "Thailand",
  size: "large",
  coat: "curly",
  hypoallergenic: true
})

# Print the response
puts response
```


### Error Handling

```ruby
begin
  response = client.execute({ name: "maine coon", breed: "siamese", origin: "Thailand", size: "large", coat: "curly", hypoallergenic: true })
  puts response["data"]
rescue APIVerve::Catbreeds::ValidationError => e
  puts "Validation error: #{e.errors.join(', ')}"
rescue APIVerve::Catbreeds::APIError => e
  puts "API error: #{e.message}"
  puts "Status code: #{e.status_code}"
end
```

### Debug Mode

```ruby
# Enable debug logging
client = APIVerve::Catbreeds::Client.new(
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

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/catbreeds?utm_source=rubygems&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/catbreeds?utm_source=ruby&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/catbreeds?utm_source=ruby&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This gem is available under the [MIT License](LICENSE).

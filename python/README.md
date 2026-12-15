Cat Breeds API
============

Cat Breeds returns breed records by name or alternate name, or filtered by country of origin, size, coat type and lower-allergen status. Every plan gets the breed name, other names, origin, registry status, size, coat, wild ancestry and parent breeds. Paid plans add weight and lifespan ranges, temperament traits, 1-5 ratings for energy, grooming, shedding, voice and affection, the lower-allergen flag and a short description. Covers 94 breeds.


[![PyPI version](https://img.shields.io/pypi/v/apiverve-catbreeds.svg)](https://pypi.org/project/apiverve-catbreeds/)

This is a Python wrapper for the [Cat Breeds API](https://apiverve.com/marketplace/catbreeds?utm_source=pypi&utm_medium=referral&utm_content=readme)

---

## Installation

Using `pip`:

```bash
pip install apiverve-catbreeds
```

Using `pip3`:

```bash
pip3 install apiverve-catbreeds
```

---

## Configuration

Before using the Cat Breeds API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=pypi&utm_medium=referral&utm_content=readme)

---

## Quick Start

Here's a simple example to get you started quickly:

```python
from apiverve_catbreeds.apiClient import CatbreedsAPIClient

# Initialize the client with your APIVerve API key
api = CatbreedsAPIClient("[YOUR_API_KEY]")

query = {
    "name": "maine coon",
    "breed": "siamese",
    "origin": "Thailand",
    "size": "large",
    "coat": "curly",
    "hypoallergenic": true
}

try:
    # Make the API call
    result = api.execute(query)

    # Print the result
    print(result)
except Exception as e:
    print(f"Error: {e}")
```

---

## Usage

The Cat Breeds API documentation is found here: [https://docs.apiverve.com/ref/catbreeds](https://docs.apiverve.com/ref/catbreeds?utm_source=pypi&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

```python
# Import the client module
from apiverve_catbreeds.apiClient import CatbreedsAPIClient

# Initialize the client with your APIVerve API key
api = CatbreedsAPIClient("[YOUR_API_KEY]")
```

---

## Perform Request

Using the API client, you can perform requests to the API.

###### Define Query

```python
query = {
    "name": "maine coon",
    "breed": "siamese",
    "origin": "Thailand",
    "size": "large",
    "coat": "curly",
    "hypoallergenic": true
}
```

###### Simple Request

```python
# Make a request to the API
result = api.execute(query)

# Print the result
print(result)
```

###### Example Response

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

---

## Error Handling

The API client provides comprehensive error handling through the `CatbreedsAPIClientError` exception. Here are some examples:

### Basic Error Handling

```python
from apiverve_catbreeds.apiClient import CatbreedsAPIClient, CatbreedsAPIClientError

api = CatbreedsAPIClient("[YOUR_API_KEY]")

query = {
    "name": "maine coon",
    "breed": "siamese",
    "origin": "Thailand",
    "size": "large",
    "coat": "curly",
    "hypoallergenic": true
}

try:
    result = api.execute(query)
    print("Success!")
    print(result)
except CatbreedsAPIClientError as e:
    print(f"API Error: {e.message}")
    if e.status_code:
        print(f"Status Code: {e.status_code}")
    if e.response:
        print(f"Response: {e.response}")
```

### Handling Specific Error Types

```python
from apiverve_catbreeds.apiClient import CatbreedsAPIClient, CatbreedsAPIClientError

api = CatbreedsAPIClient("[YOUR_API_KEY]")

query = {
    "name": "maine coon",
    "breed": "siamese",
    "origin": "Thailand",
    "size": "large",
    "coat": "curly",
    "hypoallergenic": true
}

try:
    result = api.execute(query)

    # Check for successful response
    if result.get('status') == 'success':
        print("Request successful!")
        print(result.get('data'))
    else:
        print(f"API returned an error: {result.get('error')}")

except CatbreedsAPIClientError as e:
    # Handle API client errors
    if e.status_code == 401:
        print("Unauthorized: Invalid API key")
    elif e.status_code == 429:
        print("Rate limit exceeded")
    elif e.status_code >= 500:
        print("Server error - please try again later")
    else:
        print(f"API error: {e.message}")
except Exception as e:
    # Handle unexpected errors
    print(f"Unexpected error: {str(e)}")
```

### Using Context Manager (Recommended)

The client supports the context manager protocol for automatic resource cleanup:

```python
from apiverve_catbreeds.apiClient import CatbreedsAPIClient, CatbreedsAPIClientError

query = {
    "name": "maine coon",
    "breed": "siamese",
    "origin": "Thailand",
    "size": "large",
    "coat": "curly",
    "hypoallergenic": true
}

# Using context manager ensures proper cleanup
with CatbreedsAPIClient("[YOUR_API_KEY]") as api:
    try:
        result = api.execute(query)
        print(result)
    except CatbreedsAPIClientError as e:
        print(f"Error: {e.message}")
# Session is automatically closed here
```

---

## Advanced Features

### Debug Mode

Enable debug logging to see detailed request and response information:

```python
from apiverve_catbreeds.apiClient import CatbreedsAPIClient

# Enable debug mode
api = CatbreedsAPIClient("[YOUR_API_KEY]", debug=True)

query = {
    "name": "maine coon",
    "breed": "siamese",
    "origin": "Thailand",
    "size": "large",
    "coat": "curly",
    "hypoallergenic": true
}

# Debug information will be printed to console
result = api.execute(query)
```

### Manual Session Management

If you need to manually manage the session lifecycle:

```python
from apiverve_catbreeds.apiClient import CatbreedsAPIClient

api = CatbreedsAPIClient("[YOUR_API_KEY]")

query = {
    "name": "maine coon",
    "breed": "siamese",
    "origin": "Thailand",
    "size": "large",
    "coat": "curly",
    "hypoallergenic": true
}

try:
    result = api.execute(query)
    print(result)
finally:
    # Manually close the session when done
    api.close()
```

---

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=pypi&utm_medium=referral&utm_content=readme).

---

## Updates
Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=pypi&utm_medium=referral&utm_content=readme) and all legal documents and agreements.

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

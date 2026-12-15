# Cat Breeds API

Cat Breeds returns breed records by name or alternate name, or filtered by country of origin, size, coat type and lower-allergen status. Every plan gets the breed name, other names, origin, registry status, size, coat, wild ancestry and parent breeds. Paid plans add weight and lifespan ranges, temperament traits, 1-5 ratings for energy, grooming, shedding, voice and affection, the lower-allergen flag and a short description. Covers 94 breeds.

[![npm version](https://img.shields.io/npm/v/@apiverve/catbreeds.svg)](https://www.npmjs.com/package/@apiverve/catbreeds)

This is a JavaScript wrapper for the [Cat Breeds API](https://apiverve.com/marketplace/catbreeds?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Installation

Using npm:
```shell
npm install @apiverve/catbreeds
```

Using yarn:
```shell
yarn add @apiverve/catbreeds
```

---

## Configuration

Before using the Cat Breeds API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Quick Start

[Get started with the Quick Start Guide](https://docs.apiverve.com/quickstart?utm_source=npm&utm_medium=referral&utm_content=readme)

The Cat Breeds API documentation is found here: [https://docs.apiverve.com/ref/catbreeds](https://docs.apiverve.com/ref/catbreeds?utm_source=npm&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

```javascript
const catbreedsAPI = require('@apiverve/catbreeds');
const api = new catbreedsAPI({
    api_key: '[YOUR_API_KEY]'
});
```

---

## Usage

---

### Perform Request

Using the API is simple. All you have to do is make a request. The API will return a response with the data you requested.

```javascript
var query = {
  name: "maine coon",
  breed: "siamese",
  origin: "Thailand",
  size: "large",
  coat: "curly",
  hypoallergenic: true
};

api.execute(query, function (error, data) {
    if (error) {
        return console.error(error);
    } else {
        console.log(data);
    }
});
```

---

### Using Promises

You can also use promises to make requests. The API returns a promise that you can use to handle the response.

```javascript
var query = {
  name: "maine coon",
  breed: "siamese",
  origin: "Thailand",
  size: "large",
  coat: "curly",
  hypoallergenic: true
};

api.execute(query)
    .then(data => {
        console.log(data);
    })
    .catch(error => {
        console.error(error);
    });
```

---

### Using Async/Await

You can also use async/await to make requests. The API returns a promise that you can use to handle the response.

```javascript
async function makeRequest() {
    var query = {
  name: "maine coon",
  breed: "siamese",
  origin: "Thailand",
  size: "large",
  coat: "curly",
  hypoallergenic: true
};

    try {
        const data = await api.execute(query);
        console.log(data);
    } catch (error) {
        console.error(error);
    }
}
```

---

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

---

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## Updates

Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=npm&utm_medium=referral&utm_content=readme) and [Privacy Policy](https://apiverve.com/privacy?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

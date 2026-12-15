/**
 * Cat Breeds API - Basic Usage Example
 *
 * This example demonstrates the basic usage of the Cat Breeds API.
 * API Documentation: https://docs.apiverve.com/ref/catbreeds
 */

const API_KEY = process.env.APIVERVE_API_KEY || 'YOUR_API_KEY_HERE';
const API_URL = 'https://api.apiverve.com/v1/catbreeds';

/**
 * Make a GET request to the Cat Breeds API
 */
async function callCatBreedsAPI() {
  try {
    // Query parameters
    const params &#x3D; new URLSearchParams({
            name: &#x27;maine coon&#x27;,
            breed: &#x27;siamese&#x27;,
            origin: &#x27;Thailand&#x27;,
            size: &#x27;large&#x27;,
            coat: &#x27;curly&#x27;
        });

    const response = await fetch(`${API_URL}?${params}`, {
      method: 'GET',
      headers: {
        'x-api-key': API_KEY
      }
    });

    // Check if response is successful
    if (!response.ok) {
      throw new Error(`HTTP error! status: ${response.status}`);
    }

    const data = await response.json();

    // Check API response status
    if (data.status === 'ok') {
      console.log('✓ Success!');
      console.log('Response data:', data.data);
      return data.data;
    } else {
      console.error('✗ API Error:', data.error || 'Unknown error');
      return null;
    }

  } catch (error) {
    console.error('✗ Request failed:', error.message);
    return null;
  }
}

// Run the example
callCatBreedsAPI()
  .then(result => {
    if (result) {
      console.log('\n📊 Final Result:');
      console.log(JSON.stringify(result, null, 2));
    }
  });

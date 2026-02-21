

# sol_odl

Rails Integration Project for ODL API Testing

## Project Structure
- `app/`: Rails application code
- `config/`: Configuration files
- `db/`: Database schema and seeds
- `lib/odl_client.rb`: ODL API client implementation
- `.github/`: Copilot instructions and workflows

## ODL API Overview
The On Demand Land (ODL) API provides endpoints for land data management and user operations. It follows the JSON-API standard for requests and responses.

### Authentication
ODL is transitioning to Subscription Key Authentication. Each request must include:

```
Ocp-Apim-Subscription-Key: <your subscription key>
```

in the request headers. Contact ODL support to obtain your subscription key.

### Activate User Endpoint
- **URL:** `PUT https://api.ondemandquorum.com/land/v2/users/{id}/activate`
- **Headers:**
   - `Ocp-Apim-Subscription-Key: <your subscription key>`
   - `Content-Type: application/json`
- **Response:**
   - `200 OK`: User activated, returns user details
   - `400 Bad Request`, `404 Not Found`, `500 Internal Server Error`: Error responses follow JSON-API error format

## Rails ODL Client Usage
The custom ODL client is implemented in `lib/odl_client.rb`.

### Example Usage

```ruby
require 'odl_client'

# Initialize client with your subscription key
client = OdlClient.new('your-subscription-key')

# Activate a user by ID
result = client.activate_user(123)
if result['data'] && result['data']['active']
   puts "User activated: #{result['data']['name']}"
else
   puts "Activation failed: #{result['error'] || result['body']}"
end
```

### Adding to Rails
Place `odl_client.rb` in the `lib/` directory. You can use it in controllers, jobs, or services for API integration and testing.

## License
MIT

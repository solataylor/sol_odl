# lib/odl_client.rb

require 'net/http'
require 'uri'

class OdlClient
  API_BASE = 'https://api.ondemandquorum.com/land/v2'

  def initialize(subscription_key)
    @subscription_key = subscription_key
  end

  # Activate a user by ID
  def activate_user(user_id)
    uri = URI("#{API_BASE}/users/#{user_id}/activate")
    request = Net::HTTP::Put.new(uri)
    request['Ocp-Apim-Subscription-Key'] = @subscription_key
    request['Content-Type'] = 'application/json'

    response = Net::HTTP.start(uri.hostname, uri.port, use_ssl: true) do |http|
      http.request(request)
    end

    parse_response(response)
  end

  private

  def parse_response(response)
    case response
    when Net::HTTPSuccess
      JSON.parse(response.body)
    else
      {
        error: true,
        status: response.code,
        body: response.body
      }
    end
  end
end

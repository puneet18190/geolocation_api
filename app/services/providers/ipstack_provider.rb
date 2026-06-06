require "faraday"

module Providers
  class IpstackProvider < BaseProvider
    BASE_URL = "http://api.ipstack.com"

    def initialize
      @api_key = ENV.fetch("IPSTACK_API_KEY")
    end

    def fetch(query)
      response = Faraday.get("#{BASE_URL}/#{query}", access_key: @api_key)

      body = JSON.parse(response.body)

      raise StandardError, body["error"]["info"] if body["error"]

      {
        country: body["country_name"],
        region: body["region_name"],
        city: body["city"],
        zip: body["zip"],
        latitude: body["latitude"],
        longitude: body["longitude"]
      }
    end
  end
end

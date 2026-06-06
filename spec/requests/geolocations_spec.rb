require "rails_helper"

RSpec.describe "Geolocations API", type: :request do
  let(:headers) do
    { "Authorization" => "secret" }
  end

  let(:valid_params) do
    { query: "8.8.8.8" }
  end

  let(:geo_data) do
    {
      country: "USA",
      city: "NYC",
      region: "NY",
      zip: "10001",
      latitude: 1.1,
      longitude: 2.2
    }
  end

  describe "POST /api/v1/geolocations" do
    it "returns unauthorized without token" do
      post "/api/v1/geolocations", params: valid_params
      expect(response).to have_http_status(:unauthorized)
    end

    it "creates geolocation with valid token" do
      allow_any_instance_of(Providers::IpstackProvider)
        .to receive(:fetch)
        .and_return(geo_data)

      post "/api/v1/geolocations",
        params: valid_params,
        headers: headers

      expect(response).to have_http_status(:created)

      json = JSON.parse(response.body)
      expect(json["data"]["attributes"]["city"]).to eq("NYC")
    end

    it "returns valid JSON API structure" do
      allow_any_instance_of(Providers::IpstackProvider)
        .to receive(:fetch)
        .and_return(geo_data)

      post "/api/v1/geolocations",
           params: valid_params,
           headers: headers

      json = JSON.parse(response.body)

      expect(json).to have_key("data")
      expect(json["data"]).to have_key("attributes")

      expect(json["data"]["attributes"]).to include(
        "city",
        "country",
        "latitude",
        "longitude"
      )
    end

    it "handles provider failure gracefully" do
      allow_any_instance_of(Providers::IpstackProvider)
        .to receive(:fetch)
        .and_raise(StandardError.new("API down"))

      post "/api/v1/geolocations",
        params: valid_params,
        headers: headers

      expect(response).to have_http_status(:unprocessable_entity)
    end

    it "does not create duplicate records for same query" do
      allow_any_instance_of(Providers::IpstackProvider)
        .to receive(:fetch)
        .and_return(geo_data)

      post "/api/v1/geolocations", params: valid_params, headers: headers
      post "/api/v1/geolocations", params: valid_params, headers: headers

      expect(Geolocation.where(query: "8.8.8.8").count).to eq(1)
    end

    it "rejects invalid query format" do
      post "/api/v1/geolocations",
        params: { query: "invalid!!!" },
        headers: headers

      expect(response).to have_http_status(:unprocessable_entity)
    end
  end

  describe "GET /api/v1/geolocations/:id" do
    it "returns not found for missing record" do
      get "/api/v1/geolocations/unknown", headers: headers
      expect(response).to have_http_status(:not_found)
    end
  end

  describe "concurrent requests" do
    it "handles repeated rapid requests safely" do
      Geolocation.delete_all

      allow_any_instance_of(Providers::IpstackProvider)
        .to receive(:fetch)
        .and_return(geo_data)

      threads = 5.times.map do
        Thread.new do
          post "/api/v1/geolocations",
            params: valid_params,
            headers: headers
        end
      end

      threads.each(&:join)

      expect(Geolocation.where(query: "8.8.8.8").count).to eq(1)
    end
  end
end

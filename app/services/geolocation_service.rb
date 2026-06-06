class GeolocationService
  def initialize(provider: Providers::IpstackProvider.new)
    @provider = provider
  end

  def create(query)
    query = normalize(query)

    existing = Geolocation.find_by(query: query)
    return existing if existing

    geo_data = @provider.fetch(query)

    Geolocation.create!(
      query: query,
      query_type: query_type(query),
      **geo_data
    )
  end

  private

  attr_reader :provider

  def normalize(query)
    query.strip.downcase
  end

  def query_type(query)
    ip?(query) ? "ip" : "url"
  end

  def ip?(query)
    IPAddr.new(query)
    true
  rescue
    false
  end
end

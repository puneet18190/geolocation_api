require "rails_helper"

RSpec.describe Geolocation, type: :model do
  it "is invalid without query" do
    geo = Geolocation.new(query: nil)

    expect(geo.valid?).to eq(false)
  end

  it "accepts valid query types" do
    geo = Geolocation.new(query: "8.8.8.8", query_type: "ip")

    expect(geo.valid?).to eq(true)
  end

  it "rejects invalid query_type" do
    geo = Geolocation.new(query: "google.com", query_type: "invalid")

    expect(geo.valid?).to eq(false)
  end
end

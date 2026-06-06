require "rails_helper"

RSpec.describe GeolocationService do
  let(:provider) { instance_double(Providers::BaseProvider) }

  subject { described_class.new(provider: provider) }

  let(:geo_data) do
    {
      country: "USA",
      city: "NYC",
      region: "NY",
      zip: "10001",
      latitude: 10.0,
      longitude: 20.0
    }
  end

  describe "#create" do
    it "creates new record when not cached" do
      expect(provider).to receive(:fetch).with("8.8.8.8").and_return(geo_data)

      expect {
        subject.create("8.8.8.8")
      }.to change(Geolocation, :count).by(1)
    end

    it "returns cached record if exists" do
      expect(provider).to receive(:fetch).once.and_return(geo_data)

      first = subject.create("8.8.8.8")
      second = subject.create("8.8.8.8")

      expect(second.id).to eq(first.id)
    end

    it "normalizes query input" do
      expect(provider).to receive(:fetch).with("8.8.8.8").and_return(geo_data)

      subject.create(" 8.8.8.8 ")
    end

    it "does not call provider twice for same query (cache behavior)" do
      expect(provider).to receive(:fetch).once.and_return(geo_data)

      subject.create("8.8.8.8")
      subject.create("8.8.8.8")
    end
  end

  describe "edge cases" do
    it "handles invalid IP gracefully" do
      expect(provider).to receive(:fetch).and_raise(StandardError)

      expect {
        subject.create("invalid-ip")
      }.to raise_error(StandardError)
    end
  end
end

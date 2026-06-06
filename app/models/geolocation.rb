class Geolocation < ApplicationRecord
  validates :query, presence: true
  validates :query_type, inclusion: {
    in: %w[ip url]
  }
end

class GeolocationSerializer
  include JSONAPI::Serializer

  attributes(
    :query,
    :query_type,
    :country,
    :region,
    :city,
    :zip,
    :latitude,
    :longitude
  )
end

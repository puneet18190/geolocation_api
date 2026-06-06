FactoryBot.define do
  factory :geolocation do
    query { "MyString" }
    query_type { "MyString" }
    country { "MyString" }
    region { "MyString" }
    city { "MyString" }
    zip { "MyString" }
    latitude { 1.5 }
    longitude { 1.5 }
  end
end

class CreateGeolocations < ActiveRecord::Migration[8.1]
  def change
    create_table :geolocations do |t|
      t.string :query
      t.string :query_type
      t.string :country
      t.string :region
      t.string :city
      t.string :zip
      t.float :latitude
      t.float :longitude

      t.timestamps
    end

    add_index :geolocations, :query, unique: true
  end
end

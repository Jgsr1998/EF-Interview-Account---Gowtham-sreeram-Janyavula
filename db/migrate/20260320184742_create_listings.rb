class CreateListings < ActiveRecord::Migration[8.1]
  def change
    create_table :listings do |t|
      t.string :listing_number, null: false
      t.decimal :listing_price
      t.text :summary
      t.string :status
      t.string :hubspot_deal_id

      t.timestamps
    end

    add_index :listings, :listing_number, unique: true
  end
end

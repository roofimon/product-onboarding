class CreateAuctions < ActiveRecord::Migration[8.1]
  def change
    create_table :auctions do |t|
      t.references :product, null: false, foreign_key: true
      t.references :provider, null: false, foreign_key: { to_table: :users }
      t.date :start_date
      t.time :start_time
      t.date :end_date
      t.time :end_time
      t.integer :status

      t.timestamps
    end
  end
end

class CreateConsumptionRecords < ActiveRecord::Migration[8.0]
  def change
    create_table :consumption_records do |t|
      t.references :believer, null: false, foreign_key: true
      t.string :item_name
      t.integer :amount
      t.text :notes
      t.datetime :consumed_at

      t.timestamps
    end
  end
end

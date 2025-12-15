class CreateOrders < ActiveRecord::Migration[8.0]
    def change
      create_table :orders do |t|
        t.references :member, null: false, foreign_key: true
        t.decimal :total_amount, precision: 10, scale: 2, null: false
        t.integer :status, default: 0
        t.text :notes
  
        t.timestamps
      end
    end
  end
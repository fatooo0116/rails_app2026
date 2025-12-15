class CreateBelievers < ActiveRecord::Migration[8.0]
  def change
    create_table :believers do |t|
      t.references :temple, null: false, foreign_key: true
      t.string :name
      t.string :gender
      t.string :id_number
      t.date :solar_birthday
      t.date :lunar_birthday
      t.integer :lunar_birthday_year
      t.integer :birth_hour
      t.string :zodiac
      t.string :phone
      t.string :mobile
      t.string :address
      t.text :notes
      t.boolean :is_household_head
      # t.references :household_head, null: false, foreign_key: true
      # 關鍵修正：明確指定外鍵參考的目標資料表是 :believers
      t.references :household_head,
                   foreign_key: { to_table: :believers },
                   index: true,
                   null: true # 戶主自己沒有戶主，所以可能為 null
      t.string :relationship_to_head

      t.timestamps
    end
  end
end

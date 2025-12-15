class CreateTemples < ActiveRecord::Migration[8.0]
  def change
    create_table :temples do |t|
      t.string :name
      t.string :address
      t.string :phone
      t.string :man_dei

      t.timestamps
    end
  end
end

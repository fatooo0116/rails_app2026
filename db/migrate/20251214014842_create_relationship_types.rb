class CreateRelationshipTypes < ActiveRecord::Migration[8.0]
  def change
    create_table :relationship_types do |t|
      t.string :name

      t.timestamps
    end

    # 確保關係名稱是唯一的
    add_index :relationship_types, :name, unique: true
  end
end

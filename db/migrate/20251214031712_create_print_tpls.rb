class CreatePrintTpls < ActiveRecord::Migration[8.0]
  def change
    create_table :print_tpls do |t|
      t.string :name
      t.string :template_type
      t.text :content
      t.string :description

      t.timestamps
    end
    add_index :print_tpls, :name, unique: true
  end
end

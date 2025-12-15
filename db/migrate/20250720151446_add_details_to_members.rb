class AddDetailsToMembers < ActiveRecord::Migration[8.0]
  def change
    add_column :members, :name, :string
    add_column :members, :phone, :string
  end
end

class AddRelationshipTypeToBelievers < ActiveRecord::Migration[8.0]
  def change
    # 1. 移除舊的字串欄位 (如果它還存在的話)
    remove_column :believers, :relationship_to_head, :string, if_exists: true

    # 2. 新增新的外鍵欄位
    # 建立 relationship_type_id 欄位，並設置外鍵約束
    add_reference :believers, :relationship_type, null: true, foreign_key: true
  end
end

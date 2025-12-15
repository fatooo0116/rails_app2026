class AddImageUrlAndFieldsConfigToPrintTpls < ActiveRecord::Migration[8.0]
  def change
    # 1. image_url 保持不變
    add_column :print_tpls, :image_url, :string, after: :template_type

    # 2. 修正 fields_config：移除 default: {}，並設定 null: true
    # 這樣 MySQL 就能接受此定義。
    add_column :print_tpls, :fields_config, :json
    # 如果您希望 JSON 預設為 NULL，則不需要寫 null: false
  end
end

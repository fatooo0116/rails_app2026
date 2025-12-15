class PrintTpl < ApplicationRecord
  # 確保名稱存在且唯一
  validates :name, presence: true, uniqueness: true

  # 確保內容存在
  validates :content, presence: true
end

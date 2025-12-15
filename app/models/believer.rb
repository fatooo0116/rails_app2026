class Believer < ApplicationRecord
  belongs_to :temple
  # belongs_to :household_head
  #
  # 確保這行存在且拼寫正確
  has_many :consumption_records, dependent: :destroy



  belongs_to :head, class_name: "Believer", foreign_key: "household_head_id", optional: true
  has_many :family_members, class_name: "Believer", foreign_key: "household_head_id", dependent: :nullify
  # 新增的關聯：信徒屬於一個關係類型
  belongs_to :relationship_type, optional: true # 戶主自己的關係類型可以為空
end

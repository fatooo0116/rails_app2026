class Order < ApplicationRecord
  belongs_to :member
  has_many :order_items, dependent: :destroy
  
  enum status: { pending: 0, processing: 1, shipped: 2, delivered: 3, cancelled: 4 }
  
  validates :total_amount, presence: true, numericality: { greater_than: 0 }
  
  def formatted_total
    "$#{total_amount.to_f}"
  end
end
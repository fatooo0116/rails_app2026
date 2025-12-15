class Product < ApplicationRecord
    validates :name, presence: true
    validates :price, presence: true, numericality: { greater_than: 0 }
    validates :stock_quantity, presence: true, numericality: { greater_than_or_equal_to: 0 }
  
    scope :available, -> { where('stock_quantity > 0') }
  
    def in_stock?
      stock_quantity > 0
    end
  
    def formatted_price
      "$#{price.to_f}"
    end
end

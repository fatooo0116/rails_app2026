class CartItem < ApplicationRecord
    belongs_to :member
    belongs_to :product
  
    validates :quantity, presence: true, numericality: { greater_than: 0 }
    validate :stock_availability
  
    def total_price
      quantity * product.price
    end
  
    private
  
    def stock_availability
      return unless product && quantity
  
      if quantity > product.stock_quantity
        errors.add(:quantity, "cannot exceed available stock (#{product.stock_quantity})")
      end
    end
  end
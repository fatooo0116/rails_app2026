class CartsController < ApplicationController
    before_action :authenticate_member!  # 從 user 改為 member
    before_action :set_cart, only: [:show, :update, :destroy]
  
    def show
      @line_items = @cart.line_items.includes(:product)
    end
  
    def add_product
      product = Product.find(params[:product_id])
      @cart = current_member.cart || current_member.create_cart  # 從 user 改為 member
      
      line_item = @cart.line_items.find_or_initialize_by(product: product)
      line_item.quantity ||= 0
      line_item.quantity += 1
      
      if line_item.save
        redirect_to cart_path, notice: 'Product added to cart successfully.'
      else
        redirect_to products_path, alert: 'Failed to add product to cart.'
      end
    end
  
    private
  
    def set_cart
      @cart = current_member.cart  # 從 user 改為 member
      redirect_to products_path, alert: 'You have no cart yet.' unless @cart
    end
end
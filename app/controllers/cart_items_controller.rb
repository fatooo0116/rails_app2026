class CartItemsController < ApplicationController
    before_action :set_cart_item, only: [:show, :update, :destroy]
  
    def index
      @cart_items = current_member.cart_items.includes(:product)
    end
  
    def create
      @product = Product.find(params[:cart_item][:product_id])
      @cart_item = current_member.cart_items.find_by(product: @product)
  
      if @cart_item
        @cart_item.quantity += cart_item_params[:quantity].to_i
      else
        @cart_item = current_member.cart_items.build(cart_item_params)
      end
  
      if @cart_item.save
        redirect_to cart_items_path, notice: 'Item added to cart successfully.'
      else
        redirect_to @product, alert: @cart_item.errors.full_messages.join(', ')
      end
    end
  
    def update
      if @cart_item.update(cart_item_params)
        redirect_to cart_items_path, notice: 'Cart updated successfully.'
      else
        redirect_to cart_items_path, alert: @cart_item.errors.full_messages.join(', ')
      end
    end
  
    def destroy
      @cart_item.destroy
      redirect_to cart_items_path, notice: 'Item removed from cart.'
    end
  
    private
  
    def set_cart_item
      @cart_item = current_member.cart_items.find(params[:id])
    end
  
    def cart_item_params
      params.require(:cart_item).permit(:product_id, :quantity)
    end
  end
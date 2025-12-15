# app/controllers/orders_controller.rb
class OrdersController < ApplicationController
    before_action :set_order, only: [:show]
  
    def index
      @orders = current_member.orders.order(created_at: :desc)
    end
  
    def show
    end
  
    def create
      @order = current_member.orders.build(
        total_amount: current_member.cart_total,
        status: :pending
      )
  
      if @order.save
        # Create order items from cart items
        current_member.cart_items.each do |cart_item|
          @order.order_items.create!(
            product: cart_item.product,
            quantity: cart_item.quantity,
            price: cart_item.product.price
          )
          
          # Update product stock
          cart_item.product.decrement!(:stock_quantity, cart_item.quantity)
        end
  
        # Clear the cart
        current_member.cart_items.destroy_all
  
        redirect_to @order, notice: 'Order placed successfully!'
      else
        redirect_to cart_items_path, alert: 'Unable to place order.'
      end
    end
  
    private
  
    def set_order
      @order = current_member.orders.find(params[:id])
    end
  end